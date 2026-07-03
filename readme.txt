```text
▲ [Internet Client Request] (Port 80)
│
└──▶ [Internet Gateway (IGW)]
      │
      ├──▶ [Public Subnet - AZ1] ───▶ [Application Load Balancer] ◀─── [Public Subnet - AZ2]
      │                                   │                 │
      │       ┌───────────────────────────┘                 └───────────────────────────┐
      │       ▼                                                                         ▼
      │   [Private Subnet - AZ1]                                                    [Private Subnet - AZ2]
      │   ┌─────────────────────────────────────────────────────────────┐           ┌─────────────────────────────────────────────────────────────┐
      │   │ 🟢 ECS Fargate Container Task 1                             │           │ 🟢 ECS Fargate Container Task 2                             │
      │   │   ├── Port 80 (Flask Application Engine)                    │           │   ├── Port 80 (Flask Application Engine)                    │
      │   │   └── Boot Sequence via [NAT Gateway] ──▶ Pull Base Image   │           │   └── Boot Sequence via [NAT Gateway] ──▶ Pull Base Image   │
      │   └──────────────────────────────┬──────────────────────────────┘           └──────────────────────────────┬──────────────────────────────┘
      │                                  │                                                                         │
      └──────────────────────────────────┼─────────────────────────────────────────────────────────────────────────┤
                                         ▼                                                                         ▼
                         [IAM Task Execution Role]                                                           [IAM Task Role]
                                         │                                                                         │
                        ┌────────────────┴────────────────┐                                       ┌────────────────┴────────────────┐
                        ▼                                 ▼                                       ▼                                 ▼
           [AWS Public ECR Gallery]             [CloudWatch Logs]                       [AWS Secrets Manager]               [Target Scaling]
           (Pull Python Image Basis)           (Stream /ecs/flask-app)                 (Decoupled Sensitive Keys)           (Dynamic Max 4 Tasks)
```
