###############################################################################
# HRMS QA - EC2 backend stack (us-west-1)   [apply this FIRST]
#   - Ubuntu instance + key pair, attached to the EXISTING Elastic IP (Name tag: HRMS-QA)
#   - Uses the team's SHARED VPC, subnet and security group (no VPC/subnet/SG created here)
# After apply, pass the `backend_public_dns` output to the s3_cloudfront stack
# as its `backend_origin_domain` variable.
###############################################################################

terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "aws" {
  region = var.region
}

###############################################################################
# Variables
###############################################################################

variable "region" {
  type    = string
  default = "us-west-1"
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "root_volume_size" {
  description = "Root volume size in GiB"
  type        = number
  default     = 100
}

variable "ssh_allowed_cidr" {
  description = "CIDR allowed to SSH, e.g. 203.0.113.10/32 (your public IP)"
  type        = string
  default     = "203.0.113.10/32"
}

variable "backend_port" {
  type    = number
  default = 3000
}

variable "key_pair_name" {
  type    = string
  default = "HRMS-QA-KEY"
}

# --- Shared team infrastructure (do not create separate VPCs/subnets/SGs) ---

variable "vpc_id" {
  description = "Shared VPC ID"
  type        = string
  default     = "vpc-0b26bce25b3315b36"
}

variable "subnet_ids" {
  description = "Subnets; the instance is placed in the first one"
  type        = list(string)
  default = [
    "subnet-0814814ae500d990e",
  ]
}

variable "security_group_id" {
  description = "Shared security group ID"
  type        = string
  default     = "sg-0a96c7e0aba9370ac"
}

variable "manage_sg_rules" {
  description = "If true, Terraform adds the SSH and backend-port ingress rules to the SHARED security group. Leave false if the rules already exist or others own the SG."
  type        = bool
  default     = false
}

variable "allow_all_tcp" {
  description = "If true, Terraform adds an ingress rule to the SHARED security group allowing ALL TCP ports (0-65535) from allow_all_tcp_cidr."
  type        = bool
  default     = true
}

variable "allow_all_tcp_cidr" {
  description = "Source CIDR for the all-TCP rule. 0.0.0.0/0 = the whole internet; tighten it if you can."
  type        = string
  default     = "0.0.0.0/0"
}

###############################################################################
# Data sources
###############################################################################

# Look up the primary subnet so a wrong subnet/VPC pairing fails at plan time
data "aws_subnet" "primary" {
  id = var.subnet_ids[0]
}

# Canonical's Ubuntu 26.04 LTS (amd64). Verify the name filter in your account
# with: aws ec2 describe-images --owners 099720109477 --filters "Name=name,Values=ubuntu/images/hvm-ssd-gp3/ubuntu-*-26.04-amd64-server-*"
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-*-26.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Existing Elastic IP, looked up by its Name tag (must match exactly one EIP)
data "aws_eip" "backend" {
  filter {
    name   = "tag:Name"
    values = ["HRMS-QA"]
  }
}

data "aws_ec2_managed_prefix_list" "cloudfront" {
  count = var.manage_sg_rules ? 1 : 0
  name  = "com.amazonaws.global.cloudfront.origin-facing"
}

###############################################################################
# Key pair (RSA, .pem)
# NOTE: the generated private key is stored in Terraform state. Protect the
# state (remote backend with encryption), or import your existing key instead.
###############################################################################

resource "tls_private_key" "hrms" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "hrms" {
  key_name   = var.key_pair_name
  public_key = tls_private_key.hrms.public_key_openssh
}

resource "local_sensitive_file" "pem" {
  content         = tls_private_key.hrms.private_key_pem
  filename        = "${path.module}/${var.key_pair_name}.pem"
  file_permission = "0400"
}

###############################################################################
# Shared security group (NOT created here)
# The SG must already allow: TCP 22 from your admin IP, and TCP <backend_port>
# from the CloudFront origin-facing prefix list. Set manage_sg_rules = true to
# have Terraform add those two ingress rules to the shared SG.
###############################################################################

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  count             = var.manage_sg_rules ? 1 : 0
  security_group_id = var.security_group_id
  description       = "SSH from admin IP"
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
  cidr_ipv4         = var.ssh_allowed_cidr
}

resource "aws_vpc_security_group_ingress_rule" "app_from_cloudfront" {
  count             = var.manage_sg_rules ? 1 : 0
  security_group_id = var.security_group_id
  description       = "Backend port from CloudFront origin-facing IPs"
  ip_protocol       = "tcp"
  from_port         = var.backend_port
  to_port           = var.backend_port
  prefix_list_id    = data.aws_ec2_managed_prefix_list.cloudfront[0].id
}

resource "aws_vpc_security_group_ingress_rule" "all_tcp" {
  count             = var.allow_all_tcp ? 1 : 0
  security_group_id = var.security_group_id
  description       = "All TCP ports"
  ip_protocol       = "tcp"
  from_port         = 0
  to_port           = 65535
  cidr_ipv4         = var.allow_all_tcp_cidr
}

###############################################################################
# EC2 instance + association with existing Elastic IP
###############################################################################

resource "aws_instance" "backend" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.hrms.key_name
  subnet_id              = var.subnet_ids[0]
  vpc_security_group_ids = [var.security_group_id]

  root_block_device {
    volume_type = "gp3"
    volume_size = var.root_volume_size
    encrypted   = true

    tags = { Name = "HRMS-QA" }
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required" # IMDSv2
  }

  user_data = <<-EOF
    #!/bin/bash
    set -eux
    apt-get update -y
    apt-get install -y docker.io
    systemctl enable --now docker
    usermod -aG docker ubuntu
  EOF

  tags = { Name = "hrms-qa-ec2" }

  lifecycle {
    ignore_changes = [ami] # don't replace the instance when a newer AMI is published

    precondition {
      condition     = data.aws_subnet.primary.vpc_id == var.vpc_id
      error_message = "subnet_ids[0] does not belong to vpc_id - check the shared VPC/subnet IDs."
    }
  }
}

resource "aws_eip_association" "backend" {
  instance_id   = aws_instance.backend.id
  allocation_id = data.aws_eip.backend.id
}

###############################################################################
# Outputs
###############################################################################

output "instance_id" {
  value = aws_instance.backend.id
}

output "elastic_ip" {
  value = data.aws_eip.backend.public_ip
}

output "ssh_command" {
  value = "ssh -i ${var.key_pair_name}.pem ubuntu@${data.aws_eip.backend.public_ip}"
}

output "backend_public_dns" {
  description = "Pass this to the s3_cloudfront stack as backend_origin_domain"
  value       = data.aws_eip.backend.public_dns
}

output "backend_port" {
  description = "Pass this to the s3_cloudfront stack as backend_port (if changed from default)"
  value       = var.backend_port
}
