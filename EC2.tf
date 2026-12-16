###############################################################################
# HRMS dev - EC2 backend stack (ap-south-1)   [apply this FIRST]
#   - Ubuntu instance using the EXISTING key pair (HRMS-DEV-KEY), attached to the EXISTING Elastic IP (Name tag: HRMS-DEV)
#   - Uses the team's SHARED VPC, subnet and security group (no VPC/subnet/SG created here)
#   - 20 GiB root volume + the EXISTING EBS volume (Name tag: HRMS-dev-ebs) attached and mounted at /data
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
  default = "us-east-2"
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "root_volume_size" {
  description = "Root volume size in GiB"
  type        = number
  default     = 20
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
  description = "Name of the EXISTING EC2 key pair in AWS (not created by Terraform)"
  type        = string
  default     = "HRMS-DEV-KEY"
}

variable "docker_network_name" {
  description = "Name of the Docker bridge network created on the instance"
  type        = string
  default     = "hrms_network"
}

# --- Existing data volume (already in AWS, not created here) ---

variable "ebs_volume_name" {
  description = "Name tag of the EXISTING EBS volume to attach"
  type        = string
  default     = "HRMS-dev-ebs"
}

variable "ebs_device_name" {
  description = "Device name requested for the attachment (shows up as /dev/nvmeXn1 on Nitro instances)"
  type        = string
  default     = "/dev/sdf"
}

variable "ebs_mount_point" {
  description = "Directory where the EBS volume is mounted"
  type        = string
  default     = "/data"
}

# --- Shared team infrastructure (do not create separate VPCs/subnets/SGs) ---

variable "vpc_id" {
  description = "Shared VPC ID"
  type        = string
  default     = "vpc-0f9b932c8e1b95d2b"
}

variable "subnet_ids" {
  description = "Shared subnets; the instance is placed in the first one"
  type        = list(string)
  default = [
    "subnet-0182daac30cc7bb99",   # Subnet
  ]
}

variable "security_group_id" {
  description = "Shared security group ID"
  type        = string
  default     = "sg-049e97782017041a9"
}

variable "manage_sg_rules" {
  description = "If true, Terraform adds the SSH and backend-port ingress rules to the SHARED security group. Leave false if the rules already exist or others own the SG."
  type        = bool
  default     = false
}

variable "allow_all_tcp" {
  description = "If true, Terraform adds an ingress rule to the SHARED security group allowing ALL TCP ports (0-65535) from allow_all_tcp_cidr. Default false: the shared SG already has this rule (InvalidPermission.Duplicate); import it before enabling."
  type        = bool
  default     = false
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
    values = ["HRMS-dev"]
  }
}

# Existing key pair (already created in AWS) - looked up by name, not created here
data "aws_key_pair" "hrms" {
  key_name = var.key_pair_name
}

# Existing EBS volume, looked up by its Name tag (must match exactly one volume)
data "aws_ebs_volume" "hrms_data" {
  filter {
    name   = "tag:Name"
    values = [var.ebs_volume_name]
  }
}

data "aws_ec2_managed_prefix_list" "cloudfront" {
  count = var.manage_sg_rules ? 1 : 0
  name  = "com.amazonaws.global.cloudfront.origin-facing"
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
  key_name               = data.aws_key_pair.hrms.key_name
  subnet_id              = var.subnet_ids[0]
  vpc_security_group_ids = [var.security_group_id]

  root_block_device {
    volume_type = "gp3"
    volume_size = var.root_volume_size
    encrypted   = true

    tags = { Name = "HRMS_dev" }
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required" # IMDSv2
  }

  user_data = <<-EOF
    #!/bin/bash
    set -eux
    export DEBIAN_FRONTEND=noninteractive
 
    # ---- Docker Engine + Compose plugin from Docker's official apt repo ----
    apt-get update -y
    apt-get install -y ca-certificates curl gnupg
 
    install -m 0755 -d /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
    chmod a+r /etc/apt/keyrings/docker.asc
 
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" \
      > /etc/apt/sources.list.d/docker.list
 
    apt-get update -y
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
 
    systemctl enable --now docker
    usermod -aG docker ubuntu
 
    # ---- Wait for the Docker daemon, then create the bridge network ----
    for i in $(seq 1 30); do
      docker info >/dev/null 2>&1 && break
      sleep 2
    done
 
    docker network inspect ${var.docker_network_name} >/dev/null 2>&1 || \
      docker network create --driver bridge ${var.docker_network_name}
 
    docker --version
    docker compose version
    docker network ls

    # --- Mount the existing EBS volume (attached by aws_volume_attachment.hrms_data) ---
    # Stable device path based on the volume ID (NVMe names like nvme1n1 can change)
    DEV=/dev/disk/by-id/nvme-Amazon_Elastic_Block_Store_${replace(data.aws_ebs_volume.hrms_data.id, "-", "")}

    # The attachment is created after the instance, so wait for the device (up to 5 min)
    for i in $(seq 1 60); do [ -e "$DEV" ] && break; sleep 5; done
    [ -e "$DEV" ] || { echo "EBS volume did not appear"; exit 1; }

    # Create a filesystem ONLY if none exists (never wipes existing data)
    if ! blkid "$DEV" >/dev/null 2>&1; then mkfs.ext4 "$DEV"; fi

    mkdir -p ${var.ebs_mount_point}
    UUID=$(blkid -s UUID -o value "$DEV")
    FSTYPE=$(blkid -s TYPE -o value "$DEV")
    grep -q "$UUID" /etc/fstab || echo "UUID=$UUID ${var.ebs_mount_point} $FSTYPE defaults,nofail 0 2" >> /etc/fstab
    mount -a
  EOF

  tags = { Name = "HRMS-dev-ec2" }

  lifecycle {
    ignore_changes = [ami] # don't replace the instance when a newer AMI is published

    precondition {
      condition     = data.aws_subnet.primary.vpc_id == var.vpc_id
      error_message = "subnet_ids[0] does not belong to vpc_id - check the shared VPC/subnet IDs."
    }

    precondition {
      condition     = data.aws_ebs_volume.hrms_data.availability_zone == data.aws_subnet.primary.availability_zone
      error_message = "The EBS volume is in a different Availability Zone than subnet_ids[0]. EBS volumes can only attach within their own AZ."
    }
  }
}

resource "aws_eip_association" "backend" {
  instance_id   = aws_instance.backend.id
  allocation_id = data.aws_eip.backend.id
}

# Attach the EXISTING EBS volume (the volume itself is not managed/destroyed by Terraform)
resource "aws_volume_attachment" "hrms_data" {
  device_name = var.ebs_device_name
  volume_id   = data.aws_ebs_volume.hrms_data.id
  instance_id = aws_instance.backend.id

  stop_instance_before_detaching = true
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
  value = "ssh -i <path-to-${var.key_pair_name}.pem> ubuntu@${data.aws_eip.backend.public_ip}"
}

output "backend_public_dns" {
  description = "Pass this to the s3_cloudfront stack as backend_origin_domain"
  value       = data.aws_eip.backend.public_dns
}

output "backend_port" {
  description = "Pass this to the s3_cloudfront stack as backend_port (if changed from default)"
  value       = var.backend_port
}

output "ebs_volume_id" {
  description = "ID of the existing EBS volume attached to the instance"
  value       = data.aws_ebs_volume.hrms_data.id
}

output "ebs_mount_point" {
  value = var.ebs_mount_point
}
