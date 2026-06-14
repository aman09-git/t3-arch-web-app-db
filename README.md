# AWS 3-Tier Architecture with Terraform, Flask, RDS, ALB & Auto Scaling

## Overview

This project demonstrates the deployment of a highly available 3-tier web application architecture on AWS using Terraform.

The application consists of:

* Presentation Layer (Application Load Balancer)
* Application Layer (EC2 Auto Scaling Group running Flask)
* Database Layer (Amazon RDS MySQL)

Infrastructure is fully automated using Terraform and follows Infrastructure as Code (IaC) principles.

---

## Architecture

```text
Users
   │
   ▼
Application Load Balancer
   │
   ▼
Auto Scaling Group
   │
   ├── EC2 Instance 1
   ├── EC2 Instance 2
   └── EC2 Instance N
   │
   ▼
Amazon RDS MySQL
```

---

## Technologies Used

### Cloud

* AWS VPC
* AWS EC2
* AWS Auto Scaling Group
* AWS Launch Template
* AWS Application Load Balancer
* AWS Target Groups
* AWS RDS MySQL
* AWS Security Groups
* AWS IAM

### Infrastructure as Code

* Terraform

### Application

* Python
* Flask
* PyMySQL
* MySQL

### Operating System

* Ubuntu 24.04 LTS

---

## Project Structure

```text
terraform-3tier-architecture/

├── modules/
│   ├── networking/
│   ├── security/
│   ├── alb/
│   ├── compute/
│   └── database/
│
├── app/
│   ├── app.py
│   ├── database.py
│   └── requirements.txt
│
├── userdata/
│   └── install_app.sh
│
├── screenshots/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
└── README.md
```

---

## Features

### Networking

* Custom VPC
* Public Subnets
* Private Subnets
* Internet Gateway
* Route Tables

### Application Layer

* Auto Scaling Group
* Launch Template
* EC2 Instances
* User Data Automation

### Load Balancing

* Application Load Balancer
* Health Checks
* Target Groups

### Database

* Amazon RDS MySQL
* Private Subnet Deployment
* Secure Connectivity

### Application Features

* Add Employee
* Get Employee Details
* Store Data in MySQL Database

Endpoints:

```bash
GET /
```

Returns:

```json
{
  "message": "Flask App Running"
}
```

```bash
GET /employees
```

Returns employee records.

```bash
POST /employee
```

Sample payload:

```json
{
  "name":"Aman",
  "email":"aman@test.com"
}
```

---

## Deployment Steps

### Clone Repository

```bash
git clone https://github.com/<your-github-username>/terraform-3tier-architecture.git

cd terraform-3tier-architecture
```

### Initialize Terraform

```bash
terraform init
```

### Validate

```bash
terraform validate
```

### Plan

```bash
terraform plan
```

### Deploy

```bash
terraform apply
```

---

## Testing

### Check Application

```bash
curl http://<ALB-DNS>
```

### Create Employee

```bash
curl -X POST http://<ALB-DNS>/employee \
-H "Content-Type: application/json" \
-d '{
"name":"Aman",
"email":"aman@test.com"
}'
```

### Fetch Employees

```bash
curl http://<ALB-DNS>/employees
```

---

## Security Considerations

* Security Groups restrict traffic between tiers.
* Database is deployed in private subnets.
* No direct internet access to RDS.
* Infrastructure managed through Terraform.
* Sensitive variables should be stored using AWS Secrets Manager.

---

## Challenges Faced

During implementation the following issues were identified and resolved:

* RDS connectivity troubleshooting
* Flask application startup issues
* Target Group health check failures
* Auto Scaling instance replacement
* Security Group communication issues
* Database table creation and validation

---

## Future Improvements

* Secrets Manager Integration
* HTTPS using ACM Certificates
* Route53 Custom Domain
* CloudWatch Monitoring
* WAF Integration
* CI/CD Pipeline using GitHub Actions
* Docker Containerization
* ECS/Fargate Deployment
* Multi-Environment Support (Dev, Stage, Prod)

---

## Screenshots

Add screenshots for:

* Terraform Apply
* VPC
* ALB
* Target Group
* Auto Scaling Group
* EC2 Instances
* RDS Database
* Application Testing
* Employee Creation
* Employee Retrieval

---

## Learning Outcomes

Through this project I gained hands-on experience with:

* Infrastructure as Code (Terraform)
* AWS Networking
* High Availability Architecture
* Auto Scaling
* Load Balancing
* RDS MySQL
* Flask Application Deployment
* Linux Administration
* Troubleshooting Production Issues

---

## Author

Aman Srivastava

DevOps | Cloud | Storage | Linux | Networking


