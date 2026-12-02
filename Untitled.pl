docker ps
CONTAINER ID   IMAGE                                   COMMAND                  CREATED        STATUS          PORTS                                                               NAMES
b21d5a9da7e5   backend-api-gateway                     "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3000->3000/tcp, [::]:3000->3000/tcp                         hrms_api_gateway
e0ba30382936   backend-payroll-service                 "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3005->3005/tcp, [::]:3005->3005/tcp                         hrms_payroll_service
e09ad0a4b4e9   backend-ticket-service                  "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3011->3011/tcp, [::]:3011->3011/tcp                         hrms_ticket_service
7edcef996947   backend-leave-service                   "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3004->3004/tcp, [::]:3004->3004/tcp                         hrms_leave_service
b82c6feea9f0   backend-employee-service                "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3001->3001/tcp, [::]:3001->3001/tcp                         hrms_employee_service
cf220ea09d13   backend-tenant-service                  "docker-entrypoint.s…"   30 hours ago   Up 5 hours      0.0.0.0:3010->3010/tcp, [::]:3010->3010/tcp                         hrms_tenant_service
d13aecdc70b4   backend-recruitment-service             "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3006->3006/tcp, [::]:3006->3006/tcp                         hrms_recruitment_service
9a5100963843   backend-auth-service                    "docker-entrypoint.s…"   30 hours ago   Up 17 minutes   0.0.0.0:3003->3003/tcp, [::]:3003->3003/tcp                         hrms_auth_service
42a89065bc96   backend-attendance-service              "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3002->3002/tcp, [::]:3002->3002/tcp                         hrms_attendance_service
d63efbb44cae   backend-asset-service                   "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3013->3013/tcp, [::]:3013->3013/tcp                         hrms_asset_service
f291af51092c   backend-exit-service                    "docker-entrypoint.s…"   30 hours ago   Up 25 seconds   0.0.0.0:3012->3012/tcp, [::]:3012->3012/tcp                         hrms_exit_service
9c6e2d2a9603   backend-payment-service                 "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3014->3014/tcp, [::]:3014->3014/tcp                         hrms_payment_service
07084d296ac0   backend-shift-service                   "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3009->3009/tcp, [::]:3009->3009/tcp                         hrms_shift_service
4c6cfdd702ba   backend-notification-service            "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:3008->3008/tcp, [::]:3008->3008/tcp                         hrms_notification_service
fde9c90c0c88   confluentinc/cp-schema-registry:7.5.0   "/etc/confluent/dock…"   30 hours ago   Up 11 hours     8081/tcp, 0.0.0.0:8082->8082/tcp, [::]:8082->8082/tcp               hrms_schema_registry
9a54602ed6ea   dpage/pgadmin4:latest                   "/entrypoint.sh"         30 hours ago   Up 11 hours     443/tcp, 0.0.0.0:5050->80/tcp, [::]:5050->80/tcp                    hrms_pgadmin
4effaaafab46   confluentinc/cp-kafka:7.5.0             "/etc/confluent/dock…"   30 hours ago   Up 11 hours     0.0.0.0:9092->9092/tcp, [::]:9092->9092/tcp                         hrms_kafka
8b49f2f6a212   postgres:15                             "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:5432->5432/tcp, [::]:5432->5432/tcp                         hrms_postgres
56e537d7acb3   redis:7                                 "docker-entrypoint.s…"   30 hours ago   Up 11 hours     0.0.0.0:6379->6379/tcp, [::]:6379->6379/tcp                         hrms_redis
cdf64db55586   confluentinc/cp-zookeeper:7.5.0         "/etc/confluent/dock…"   30 hours ago   Up 11 hours     2888/tcp, 3888/tcp, 0.0.0.0:22181->2181/tcp, [::]:22181->2181/tcp   hrms_zookeeper
ubuntu@ip-172-31-3-183:~/Backend$ docker logs b21d5a9da7e5 
[Nest] 1  - 11/30/2026, 8:35:20 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 11/30/2026, 8:35:20 AM     LOG [InstanceLoader] HttpModule dependencies initialized +213ms
[Nest] 1  - 11/30/2026, 8:35:20 AM     LOG [InstanceLoader] AppModule dependencies initialized +0ms
[Nest] 1  - 11/30/2026, 8:35:20 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +12ms
[Nest] 1  - 11/30/2026, 8:35:20 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +0ms
[Nest] 1  - 11/30/2026, 8:35:21 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-11-30T08:35:21.966Z","logger":"kafkajs"}
[Nest] 1  - 11/30/2026, 8:35:22 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:22.325Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:22 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:22.359Z","logger":"kafkajs","retryCount":0,"retryTime":246}
[Nest] 1  - 11/30/2026, 8:35:22 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:22.617Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:22 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:22.629Z","logger":"kafkajs","retryCount":1,"retryTime":538}
[Nest] 1  - 11/30/2026, 8:35:23 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:23.188Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:23 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:23.188Z","logger":"kafkajs","retryCount":2,"retryTime":1050}
[Nest] 1  - 11/30/2026, 8:35:24 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:24.247Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:24 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:24.285Z","logger":"kafkajs","retryCount":3,"retryTime":2368}
[Nest] 1  - 11/30/2026, 8:35:26 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:26.688Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:26 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:26.701Z","logger":"kafkajs","retryCount":4,"retryTime":4456}
[Nest] 1  - 11/30/2026, 8:35:31 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:31.194Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:31 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:31.195Z","logger":"kafkajs","retryCount":5,"retryTime":8520}
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

KafkaJSNonRetriableError
  Caused by: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.5:9092
    at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
    ... 3 lines matching cause stack trace ...
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  name: 'KafkaJSNumberOfRetriesExceeded',
  retriable: false,
  helpUrl: undefined,
  retryCount: 5,
  retryTime: 8520,
  [cause]: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.5:9092
      at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
      at Socket.emit (node:events:519:28)
      at emitErrorNT (node:internal/streams/destroy:170:8)
      at emitErrorCloseNT (node:internal/streams/destroy:129:3)
      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
    retriable: true,
    helpUrl: undefined,
    broker: 'kafka:9092',
    code: 'ECONNREFUSED',
    [cause]: undefined
  }
}

Node.js v22.23.5
[Nest] 1  - 11/30/2026, 8:35:40 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 11/30/2026, 8:35:40 AM     LOG [InstanceLoader] HttpModule dependencies initialized +92ms
[Nest] 1  - 11/30/2026, 8:35:40 AM     LOG [InstanceLoader] AppModule dependencies initialized +6ms
[Nest] 1  - 11/30/2026, 8:35:40 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +0ms
[Nest] 1  - 11/30/2026, 8:35:40 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +1ms
[Nest] 1  - 11/30/2026, 8:35:41 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-11-30T08:35:41.018Z","logger":"kafkajs"}
[Nest] 1  - 11/30/2026, 8:35:41 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:41.143Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:41 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:41.153Z","logger":"kafkajs","retryCount":0,"retryTime":301}
[Nest] 1  - 11/30/2026, 8:35:41 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:41.462Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:41 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:41.469Z","logger":"kafkajs","retryCount":1,"retryTime":682}
[Nest] 1  - 11/30/2026, 8:35:42 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:42.160Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:42 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:42.161Z","logger":"kafkajs","retryCount":2,"retryTime":1328}
[Nest] 1  - 11/30/2026, 8:35:43 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:43.495Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:43 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:43.498Z","logger":"kafkajs","retryCount":3,"retryTime":2552}
[Nest] 1  - 11/30/2026, 8:35:46 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:46.062Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:46 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:46.068Z","logger":"kafkajs","retryCount":4,"retryTime":4588}
[Nest] 1  - 11/30/2026, 8:35:50 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:50.660Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:50 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:50.661Z","logger":"kafkajs","retryCount":5,"retryTime":10858}
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

KafkaJSNonRetriableError
  Caused by: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.5:9092
    at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
    ... 3 lines matching cause stack trace ...
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  name: 'KafkaJSNumberOfRetriesExceeded',
  retriable: false,
  helpUrl: undefined,
  retryCount: 5,
  retryTime: 10858,
  [cause]: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.5:9092
      at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
      at Socket.emit (node:events:519:28)
      at emitErrorNT (node:internal/streams/destroy:170:8)
      at emitErrorCloseNT (node:internal/streams/destroy:129:3)
      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
    retriable: true,
    helpUrl: undefined,
    broker: 'kafka:9092',
    code: 'ECONNREFUSED',
    [cause]: undefined
  }
}

Node.js v22.23.5
[Nest] 1  - 11/30/2026, 8:35:54 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 11/30/2026, 8:35:54 AM     LOG [InstanceLoader] HttpModule dependencies initialized +60ms
[Nest] 1  - 11/30/2026, 8:35:54 AM     LOG [InstanceLoader] AppModule dependencies initialized +2ms
[Nest] 1  - 11/30/2026, 8:35:54 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +2ms
[Nest] 1  - 11/30/2026, 8:35:54 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +0ms
[Nest] 1  - 11/30/2026, 8:35:55 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-11-30T08:35:55.150Z","logger":"kafkajs"}
[Nest] 1  - 11/30/2026, 8:35:55 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:55.215Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:55 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:55.221Z","logger":"kafkajs","retryCount":0,"retryTime":290}
[Nest] 1  - 11/30/2026, 8:35:55 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:55.516Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:55 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:55.517Z","logger":"kafkajs","retryCount":1,"retryTime":610}
[Nest] 1  - 11/30/2026, 8:35:56 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:56.133Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:56 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:56.134Z","logger":"kafkajs","retryCount":2,"retryTime":1070}
[Nest] 1  - 11/30/2026, 8:35:57 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:57.209Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:57 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:57.210Z","logger":"kafkajs","retryCount":3,"retryTime":2394}
[Nest] 1  - 11/30/2026, 8:35:59 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:59.609Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:35:59 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:35:59.613Z","logger":"kafkajs","retryCount":4,"retryTime":4656}
[Nest] 1  - 11/30/2026, 8:36:04 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:36:04.280Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 8:36:04 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T08:36:04.282Z","logger":"kafkajs","retryCount":5,"retryTime":9506}
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

KafkaJSNonRetriableError
  Caused by: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.5:9092
    at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
    ... 3 lines matching cause stack trace ...
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  name: 'KafkaJSNumberOfRetriesExceeded',
  retriable: false,
  helpUrl: undefined,
  retryCount: 5,
  retryTime: 9506,
  [cause]: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.5:9092
      at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
      at Socket.emit (node:events:519:28)
      at emitErrorNT (node:internal/streams/destroy:170:8)
      at emitErrorCloseNT (node:internal/streams/destroy:129:3)
      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
    retriable: true,
    helpUrl: undefined,
    broker: 'kafka:9092',
    code: 'ECONNREFUSED',
    [cause]: undefined
  }
}

Node.js v22.23.5
[Nest] 1  - 11/30/2026, 8:36:08 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 11/30/2026, 8:36:08 AM     LOG [InstanceLoader] HttpModule dependencies initialized +56ms
[Nest] 1  - 11/30/2026, 8:36:08 AM     LOG [InstanceLoader] AppModule dependencies initialized +1ms
[Nest] 1  - 11/30/2026, 8:36:08 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +3ms
[Nest] 1  - 11/30/2026, 8:36:08 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +0ms
[Nest] 1  - 11/30/2026, 8:36:09 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-11-30T08:36:09.182Z","logger":"kafkajs"}
[Nest] 1  - 11/30/2026, 8:36:09 AM     LOG [ServerKafka] INFO [Consumer] Starting {"timestamp":"2026-11-30T08:36:09.916Z","logger":"kafkajs","groupId":"gateway-consumer-server"}
[Nest] 1  - 11/30/2026, 8:36:10 AM   ERROR [ServerKafka] ERROR [Connection] Response GroupCoordinator(key: 10, version: 2) {"timestamp":"2026-11-30T08:36:10.519Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","error":"The group coordinator is not available","correlationId":2,"size":55}
[Nest] 1  - 11/30/2026, 8:36:10 AM   ERROR [ServerKafka] ERROR [Connection] Response GroupCoordinator(key: 10, version: 2) {"timestamp":"2026-11-30T08:36:10.829Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","error":"The group coordinator is not available","correlationId":3,"size":55}
[Nest] 1  - 11/30/2026, 8:36:11 AM   ERROR [ServerKafka] ERROR [Connection] Response GroupCoordinator(key: 10, version: 2) {"timestamp":"2026-11-30T08:36:11.674Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","error":"The group coordinator is not available","correlationId":4,"size":55}
[Nest] 1  - 11/30/2026, 8:36:12 AM   ERROR [ServerKafka] ERROR [Connection] Response GroupCoordinator(key: 10, version: 2) {"timestamp":"2026-11-30T08:36:12.848Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","error":"The group coordinator is not available","correlationId":5,"size":55}
[Nest] 1  - 11/30/2026, 8:36:15 AM   ERROR [ServerKafka] ERROR [Connection] Response GroupCoordinator(key: 10, version: 2) {"timestamp":"2026-11-30T08:36:15.164Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","error":"The group coordinator is not available","correlationId":6,"size":55}
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [ServerKafka] INFO [ConsumerGroup] Consumer has joined the group {"timestamp":"2026-11-30T08:36:22.425Z","logger":"kafkajs","groupId":"gateway-consumer-server","memberId":"api-gateway-server-4b1a00a0-6bb8-4c8a-84c0-57886bc0ed77","leaderId":"api-gateway-server-4b1a00a0-6bb8-4c8a-84c0-57886bc0ed77","isLeader":true,"memberAssignment":{},"groupProtocol":"RoundRobinAssigner","duration":12421}
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [NestMicroservice] Nest microservice successfully started +11ms
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [RoutesResolver] AppController {/}: +35ms
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [RouterExplorer] Mapped {/, GET} route +27ms
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [RoutesResolver] EmployeeProfileController {/api/bff/employee-profile}: +1ms
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [RouterExplorer] Mapped {/api/bff/employee-profile/:employeeId, GET} route +6ms
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [RoutesResolver] ProxyController {/}: +0ms
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [RouterExplorer] Mapped {/*, ALL} route +7ms
[Nest] 1  - 11/30/2026, 8:36:22 AM     LOG [NestApplication] Nest application successfully started +19ms
Gateway running on http://0.0.0.0:3000
[Nest] 1  - 11/30/2026, 9:03:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 11/30/2026, 9:03:47 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 11/30/2026, 9:04:08 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 11/30/2026, 9:25:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 11/30/2026, 9:25:21 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 11/30/2026, 9:26:49 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 9:29:16 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 9:29:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 9:30:46 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 9:30:49 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 9:33:27 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 11/30/2026, 9:35:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 9:37:01 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 9:40:25 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 11/30/2026, 11:11:04 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 11/30/2026, 2:29:59 PM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.5:9092 {"timestamp":"2026-11-30T14:29:59.220Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.5:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 11/30/2026, 2:30:05 PM   ERROR [ServerKafka] ERROR [Connection] Connection timeout {"timestamp":"2026-11-30T14:30:05.501Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server"}
[Nest] 1  - 12/01/2026, 4:00:40 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 12/01/2026, 4:00:41 AM     LOG [InstanceLoader] HttpModule dependencies initialized +210ms
[Nest] 1  - 12/01/2026, 4:00:41 AM     LOG [InstanceLoader] AppModule dependencies initialized +6ms
[Nest] 1  - 12/01/2026, 4:00:41 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +10ms
[Nest] 1  - 12/01/2026, 4:00:41 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +1ms
[Nest] 1  - 12/01/2026, 4:00:42 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-12-01T04:00:42.293Z","logger":"kafkajs"}
[Nest] 1  - 12/01/2026, 4:00:42 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:42.624Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:42 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:42.669Z","logger":"kafkajs","retryCount":0,"retryTime":267}
[Nest] 1  - 12/01/2026, 4:00:42 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:42.947Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:42 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:42.961Z","logger":"kafkajs","retryCount":1,"retryTime":458}
[Nest] 1  - 12/01/2026, 4:00:43 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:43.440Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:43 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:43.448Z","logger":"kafkajs","retryCount":2,"retryTime":788}
[Nest] 1  - 12/01/2026, 4:00:44 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:44.250Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:44 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:44.264Z","logger":"kafkajs","retryCount":3,"retryTime":1726}
[Nest] 1  - 12/01/2026, 4:00:45 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:45.999Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:46 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:46.000Z","logger":"kafkajs","retryCount":4,"retryTime":2982}
[Nest] 1  - 12/01/2026, 4:00:48 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:48.999Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:49 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:49.000Z","logger":"kafkajs","retryCount":5,"retryTime":5608}
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

KafkaJSNonRetriableError
  Caused by: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
    at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
    ... 3 lines matching cause stack trace ...
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  name: 'KafkaJSNumberOfRetriesExceeded',
  retriable: false,
  helpUrl: undefined,
  retryCount: 5,
  retryTime: 5608,
  [cause]: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
      at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
      at Socket.emit (node:events:519:28)
      at emitErrorNT (node:internal/streams/destroy:170:8)
      at emitErrorCloseNT (node:internal/streams/destroy:129:3)
      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
    retriable: true,
    helpUrl: undefined,
    broker: 'kafka:9092',
    code: 'ECONNREFUSED',
    [cause]: undefined
  }
}

Node.js v22.23.5
[Nest] 1  - 12/01/2026, 4:00:54 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 12/01/2026, 4:00:54 AM     LOG [InstanceLoader] HttpModule dependencies initialized +68ms
[Nest] 1  - 12/01/2026, 4:00:54 AM     LOG [InstanceLoader] AppModule dependencies initialized +3ms
[Nest] 1  - 12/01/2026, 4:00:54 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +1ms
[Nest] 1  - 12/01/2026, 4:00:54 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +3ms
[Nest] 1  - 12/01/2026, 4:00:54 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-12-01T04:00:54.610Z","logger":"kafkajs"}
[Nest] 1  - 12/01/2026, 4:00:54 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:54.682Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:54 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:54.687Z","logger":"kafkajs","retryCount":0,"retryTime":275}
[Nest] 1  - 12/01/2026, 4:00:54 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:54.966Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:54 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:54.971Z","logger":"kafkajs","retryCount":1,"retryTime":576}
[Nest] 1  - 12/01/2026, 4:00:55 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:55.555Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:55 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:55.556Z","logger":"kafkajs","retryCount":2,"retryTime":1228}
[Nest] 1  - 12/01/2026, 4:00:56 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:56.787Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:56 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:56.793Z","logger":"kafkajs","retryCount":3,"retryTime":2608}
[Nest] 1  - 12/01/2026, 4:00:59 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:59.422Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:00:59 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:00:59.427Z","logger":"kafkajs","retryCount":4,"retryTime":5642}
[Nest] 1  - 12/01/2026, 4:01:05 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:05.080Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:05 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:05.081Z","logger":"kafkajs","retryCount":5,"retryTime":12398}
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

KafkaJSNonRetriableError
  Caused by: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
    at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
    ... 3 lines matching cause stack trace ...
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  name: 'KafkaJSNumberOfRetriesExceeded',
  retriable: false,
  helpUrl: undefined,
  retryCount: 5,
  retryTime: 12398,
  [cause]: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
      at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
      at Socket.emit (node:events:519:28)
      at emitErrorNT (node:internal/streams/destroy:170:8)
      at emitErrorCloseNT (node:internal/streams/destroy:129:3)
      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
    retriable: true,
    helpUrl: undefined,
    broker: 'kafka:9092',
    code: 'ECONNREFUSED',
    [cause]: undefined
  }
}

Node.js v22.23.5
[Nest] 1  - 12/01/2026, 4:01:07 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 12/01/2026, 4:01:07 AM     LOG [InstanceLoader] HttpModule dependencies initialized +21ms
[Nest] 1  - 12/01/2026, 4:01:07 AM     LOG [InstanceLoader] AppModule dependencies initialized +1ms
[Nest] 1  - 12/01/2026, 4:01:07 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +1ms
[Nest] 1  - 12/01/2026, 4:01:07 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +0ms
[Nest] 1  - 12/01/2026, 4:01:07 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-12-01T04:01:07.916Z","logger":"kafkajs"}
[Nest] 1  - 12/01/2026, 4:01:07 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:07.944Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:07 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:07.946Z","logger":"kafkajs","retryCount":0,"retryTime":347}
[Nest] 1  - 12/01/2026, 4:01:08 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:08.296Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:08 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:08.297Z","logger":"kafkajs","retryCount":1,"retryTime":750}
[Nest] 1  - 12/01/2026, 4:01:09 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:09.052Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:09 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:09.052Z","logger":"kafkajs","retryCount":2,"retryTime":1402}
[Nest] 1  - 12/01/2026, 4:01:10 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:10.458Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:10 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:10.459Z","logger":"kafkajs","retryCount":3,"retryTime":2594}
[Nest] 1  - 12/01/2026, 4:01:13 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:13.057Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:13 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:13.059Z","logger":"kafkajs","retryCount":4,"retryTime":5832}
[Nest] 1  - 12/01/2026, 4:01:18 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:18.898Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:18 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:18.898Z","logger":"kafkajs","retryCount":5,"retryTime":12354}
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

KafkaJSNonRetriableError
  Caused by: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
    at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
    ... 3 lines matching cause stack trace ...
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  name: 'KafkaJSNumberOfRetriesExceeded',
  retriable: false,
  helpUrl: undefined,
  retryCount: 5,
  retryTime: 12354,
  [cause]: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
      at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
      at Socket.emit (node:events:519:28)
      at emitErrorNT (node:internal/streams/destroy:170:8)
      at emitErrorCloseNT (node:internal/streams/destroy:129:3)
      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
    retriable: true,
    helpUrl: undefined,
    broker: 'kafka:9092',
    code: 'ECONNREFUSED',
    [cause]: undefined
  }
}

Node.js v22.23.5
[Nest] 1  - 12/01/2026, 4:01:22 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 12/01/2026, 4:01:22 AM     LOG [InstanceLoader] HttpModule dependencies initialized +29ms
[Nest] 1  - 12/01/2026, 4:01:22 AM     LOG [InstanceLoader] AppModule dependencies initialized +0ms
[Nest] 1  - 12/01/2026, 4:01:22 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +1ms
[Nest] 1  - 12/01/2026, 4:01:22 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +3ms
[Nest] 1  - 12/01/2026, 4:01:22 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-12-01T04:01:22.329Z","logger":"kafkajs"}
[Nest] 1  - 12/01/2026, 4:01:22 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:22.363Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:22 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:22.366Z","logger":"kafkajs","retryCount":0,"retryTime":358}
[Nest] 1  - 12/01/2026, 4:01:23 AM   ERROR [ServerKafka] ERROR [Connection] Connection timeout {"timestamp":"2026-12-01T04:01:23.730Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server"}
[Nest] 1  - 12/01/2026, 4:01:23 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection timeout {"timestamp":"2026-12-01T04:01:23.735Z","logger":"kafkajs","retryCount":1,"retryTime":592}
[Nest] 1  - 12/01/2026, 4:01:24 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:24.331Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:24 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:24.332Z","logger":"kafkajs","retryCount":2,"retryTime":1014}
[Nest] 1  - 12/01/2026, 4:01:25 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:25.237Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:25 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:25.351Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:25 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:25.352Z","logger":"kafkajs","retryCount":3,"retryTime":2420}
[Nest] 1  - 12/01/2026, 4:01:27 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:27.778Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:27 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:27.778Z","logger":"kafkajs","retryCount":4,"retryTime":5610}
[Nest] 1  - 12/01/2026, 4:01:33 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:33.395Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:33 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:33.396Z","logger":"kafkajs","retryCount":5,"retryTime":10366}
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

KafkaJSNonRetriableError
  Caused by: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
    at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
    ... 3 lines matching cause stack trace ...
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  name: 'KafkaJSNumberOfRetriesExceeded',
  retriable: false,
  helpUrl: undefined,
  retryCount: 5,
  retryTime: 10366,
  [cause]: KafkaJSConnectionError: Connection error: connect ECONNREFUSED 172.18.0.14:9092
      at Socket.onError (/app/node_modules/kafkajs/src/network/connection.js:210:23)
      at Socket.emit (node:events:519:28)
      at emitErrorNT (node:internal/streams/destroy:170:8)
      at emitErrorCloseNT (node:internal/streams/destroy:129:3)
      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
    retriable: true,
    helpUrl: undefined,
    broker: 'kafka:9092',
    code: 'ECONNREFUSED',
    [cause]: undefined
  }
}

Node.js v22.23.5
[Nest] 1  - 12/01/2026, 4:01:35 AM     LOG [NestFactory] Starting Nest application...
[Nest] 1  - 12/01/2026, 4:01:35 AM     LOG [InstanceLoader] HttpModule dependencies initialized +44ms
[Nest] 1  - 12/01/2026, 4:01:35 AM     LOG [InstanceLoader] AppModule dependencies initialized +1ms
[Nest] 1  - 12/01/2026, 4:01:35 AM     LOG [InstanceLoader] ProxyModule dependencies initialized +1ms
[Nest] 1  - 12/01/2026, 4:01:35 AM     LOG [InstanceLoader] EmployeeProfileModule dependencies initialized +0ms
[Nest] 1  - 12/01/2026, 4:01:35 AM    WARN [ServerKafka] WARN [undefined] KafkaJS v2.0.0 switched default partitioner. To retain the same partitioning behavior as in previous versions, create the producer with the option "createPartitioner: Partitioners.LegacyPartitioner". See the migration guide at https://kafka.js.org/docs/migration-guide-v2.0.0#producer-new-default-partitioner for details. Silence this warning by setting the environment variable "KAFKAJS_NO_PARTITIONER_WARNING=1" {"timestamp":"2026-12-01T04:01:35.806Z","logger":"kafkajs"}
[Nest] 1  - 12/01/2026, 4:01:35 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:35.845Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:35 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:35.848Z","logger":"kafkajs","retryCount":0,"retryTime":308}
[Nest] 1  - 12/01/2026, 4:01:36 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:36.160Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:36 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:36.162Z","logger":"kafkajs","retryCount":1,"retryTime":696}
[Nest] 1  - 12/01/2026, 4:01:36 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:36.864Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:36 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:36.865Z","logger":"kafkajs","retryCount":2,"retryTime":1384}
[Nest] 1  - 12/01/2026, 4:01:38 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:38.254Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:38 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:38.258Z","logger":"kafkajs","retryCount":3,"retryTime":2578}
[Nest] 1  - 12/01/2026, 4:01:40 AM   ERROR [ServerKafka] ERROR [Connection] Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:40.848Z","logger":"kafkajs","broker":"kafka:9092","clientId":"api-gateway-server","stack":"Error: connect ECONNREFUSED 172.18.0.14:9092\n    at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1638:16)"}
[Nest] 1  - 12/01/2026, 4:01:40 AM   ERROR [ServerKafka] ERROR [BrokerPool] Failed to connect to seed broker, trying another broker from the list: Connection error: connect ECONNREFUSED 172.18.0.14:9092 {"timestamp":"2026-12-01T04:01:40.849Z","logger":"kafkajs","retryCount":4,"retryTime":5210}
[Nest] 1  - 12/01/2026, 4:01:46 AM     LOG [ServerKafka] INFO [Consumer] Starting {"timestamp":"2026-12-01T04:01:46.145Z","logger":"kafkajs","groupId":"gateway-consumer-server"}
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [ServerKafka] INFO [ConsumerGroup] Consumer has joined the group {"timestamp":"2026-12-01T04:02:15.560Z","logger":"kafkajs","groupId":"gateway-consumer-server","memberId":"api-gateway-server-a9b9ddd2-5175-40f3-82b1-126912006d97","leaderId":"api-gateway-server-a9b9ddd2-5175-40f3-82b1-126912006d97","isLeader":true,"memberAssignment":{},"groupProtocol":"RoundRobinAssigner","duration":29358}
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [NestMicroservice] Nest microservice successfully started +5ms
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [RoutesResolver] AppController {/}: +9ms
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [RouterExplorer] Mapped {/, GET} route +10ms
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [RoutesResolver] EmployeeProfileController {/api/bff/employee-profile}: +1ms
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [RouterExplorer] Mapped {/api/bff/employee-profile/:employeeId, GET} route +2ms
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [RoutesResolver] ProxyController {/}: +0ms
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [RouterExplorer] Mapped {/*, ALL} route +2ms
[Nest] 1  - 12/01/2026, 4:02:15 AM     LOG [NestApplication] Nest application successfully started +5ms
Gateway running on http://0.0.0.0:3000
[Nest] 1  - 12/01/2026, 8:51:16 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 8:51:16 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 8:51:16 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 8:53:32 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 8:53:34 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 8:59:06 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 9:07:05 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 9:17:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:17:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:17:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:18:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:18:16 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:18:17 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:20:20 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:20:20 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:23:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:23:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:23:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:23:50 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:23:50 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:23:50 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:24:04 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:24:04 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:24:04 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:24:10 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:24:10 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:24:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/create-user
[Nest] 1  - 12/01/2026, 9:24:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:24:51 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/logout
[Nest] 1  - 12/01/2026, 9:25:07 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:25:07 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:25:07 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:25:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:25:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:25:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:25:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:25:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:25:53 AM     LOG [ProxyController] Forwarding request with Tenant Header: kiaq -> /api/tenant/create
[Nest] 1  - 12/01/2026, 9:25:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:25:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:26:10 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:26:10 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:26:10 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:26:12 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:26:12 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:27:25 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/logout
[Nest] 1  - 12/01/2026, 9:28:31 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:28:37 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:28:40 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 9:28:44 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:28:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/login
[Nest] 1  - 12/01/2026, 9:28:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:28:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:28:57 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:28:57 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:28:57 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:29:03 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 9:29:28 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/create-user
[Nest] 1  - 12/01/2026, 9:29:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:29:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:29:56 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/create-user
[Nest] 1  - 12/01/2026, 9:29:57 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:29:57 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:30:00 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:30:00 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:30:06 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:30:06 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:30:17 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:30:17 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:30:17 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:30:20 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:30:20 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:30:20 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:30:22 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:30:22 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:30:25 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:30:25 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:30:32 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:30:32 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:30:32 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:30:49 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:30:49 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:30:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:30:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:30:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:30:55 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:30:55 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:30:55 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:31:10 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:31:10 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:31:12 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:31:12 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:31:31 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:31:31 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:31:31 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:31:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/subscription/plans
[Nest] 1  - 12/01/2026, 9:31:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/subscription/features
[Nest] 1  - 12/01/2026, 9:31:56 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/payment/platform/transactions
[Nest] 1  - 12/01/2026, 9:31:56 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/payment/platform/stats
[Nest] 1  - 12/01/2026, 9:31:58 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/payment/platform/stats
[Nest] 1  - 12/01/2026, 9:31:58 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/payment/platform/transactions
[Nest] 1  - 12/01/2026, 9:31:59 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/payment/platform/transactions
[Nest] 1  - 12/01/2026, 9:31:59 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/payment/platform/stats
[Nest] 1  - 12/01/2026, 9:32:05 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:32:05 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:32:05 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:32:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:32:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:32:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:32:18 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:32:18 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:32:32 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:32:32 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:33:24 AM     LOG [ProxyController] Forwarding request with Tenant Header: test -> /api/tenant/create
[Nest] 1  - 12/01/2026, 9:33:24 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:33:24 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:33:42 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:33:42 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:33:42 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:34:05 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/create-user
[Nest] 1  - 12/01/2026, 9:34:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:34:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:34:20 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:34:20 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:34:27 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:34:27 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:34:27 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:34:28 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:34:28 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:34:28 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:34:34 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 9:34:34 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 9:34:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 9:34:35 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 9:37:01 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:37:01 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:37:01 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:37:41 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user/create-user
[Nest] 1  - 12/01/2026, 9:37:41 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:37:45 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/user
[Nest] 1  - 12/01/2026, 9:37:45 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/role
[Nest] 1  - 12/01/2026, 9:37:45 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/role_permission/permission
[Nest] 1  - 12/01/2026, 9:37:56 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/subscription/plans
[Nest] 1  - 12/01/2026, 9:37:56 AM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/auth/platform/subscription/features
[Nest] 1  - 12/01/2026, 10:01:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:01:52 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:01:54 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:01:57 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:02:12 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:02:13 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:02:24 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:03:22 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:03:45 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:04:09 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:07:13 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:07:39 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:09:45 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:11:21 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:13:02 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:14:27 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:15:15 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:15:16 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:20:03 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:21:18 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:21:33 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:21:37 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:23:13 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 10:40:55 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 11:01:24 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 11:22:02 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 11:32:26 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 11:38:23 AM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 12:20:39 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 12:27:07 PM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/dashboard-metrics
[Nest] 1  - 12/01/2026, 12:27:07 PM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/platform/system-health
[Nest] 1  - 12/01/2026, 12:27:18 PM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant
[Nest] 1  - 12/01/2026, 12:27:18 PM     LOG [ProxyController] Forwarding request with Tenant Header: d29yp4g6np1dgw -> /api/tenant/stats
[Nest] 1  - 12/01/2026, 12:28:10 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:31:38 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:31:55 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:32:20 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:32:29 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:35:51 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:35:53 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:36:33 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:36:57 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:40:04 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 1:40:12 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 2:02:34 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 2:32:20 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 2:44:34 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
[Nest] 1  - 12/01/2026, 2:45:08 PM     LOG [ProxyController] Forwarding request with Tenant Header: ddsju4zpwn1tw -> /api/auth/tenant/login
ubuntu@ip-172-31-3-183:~/Backend$ docker ps

