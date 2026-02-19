# AWS Scalable Apache Infrastructure using Terraform

## 📌 Overview

This project provisions a scalable, highly available, and security-focused web infrastructure on AWS using Terraform (Infrastructure as Code).

The architecture includes a custom VPC, public and private subnets, NAT Gateway, Application Load Balancer (ALB), Launch Template based on a custom AMI, and an Auto Scaling Group (ASG).

EC2 instances are deployed inside private subnets for enhanced security, while public access is handled exclusively through the Load Balancer.

All infrastructure is deployed on Amazon Web Services.

---

## 🏗 Architecture Components

### Networking Layer

* Custom VPC
* Public Subnets (Multi-AZ)
* Private Subnets (Multi-AZ)
* Internet Gateway
* NAT Gateway (for outbound internet access from private instances)
* Route Tables and Associations
* Security Groups

### Compute & Scaling Layer

* Custom AMI

  * Created from an EC2 instance pre-installed with Apache2
* Launch Template

  * Custom AMI ID
  * Instance Type
  * Root Volume (8GB configured via block device mapping)
* Auto Scaling Group

  * Minimum, Desired, Maximum capacity
  * Multi-AZ deployment (Private Subnets)
  * Attached to Target Group

### Load Balancing Layer

* Application Load Balancer (ALB)
* Target Group
* Listener (HTTP : 80)
* Health Checks

### State Management

* Remote Backend using S3
* DynamoDB for state locking

---

## 🌐 Architecture Flow

Browser
→ Internet
→ Application Load Balancer (Public Subnets)
→ Listener (Port 80)
→ Target Group
→ Auto Scaling Group
→ EC2 Instances (Private Subnets)
→ Apache

The Application Load Balancer is the only publicly accessible component.

EC2 instances reside in private subnets and use the NAT Gateway for outbound internet access (for updates, package installs, etc.).

The Auto Scaling Group ensures elasticity and automatic instance replacement.

---

## 🔄 Key Architectural Improvement

### 🔐 Private EC2 Deployment

Unlike basic setups where EC2 instances reside in public subnets, this architecture places all compute resources inside private subnets.

Benefits:

* No direct public IP exposure
* Reduced attack surface
* Controlled inbound traffic strictly through ALB
* Outbound internet access managed via NAT Gateway

This aligns with real-world production infrastructure patterns.

---

## ⚠️ Important Configuration Steps (Before Running Terraform)

This project uses a remote backend for storing Terraform state.

Before running `terraform init`, you must update the S3 backend configuration inside `providers.tf`.

Open:

```
providers.tf
```

Locate the backend block:

```
backend "s3" {
  bucket         = "your-bucket-name"
  key            = "terraform.tfstate"
  region         = "your-region"
  dynamodb_table = "your-dynamodb-table"
  encrypt        = true
}
```

Replace:

* `"your-bucket-name"` with your actual S3 bucket name
* `"your-region"` with your AWS region
* `"your-dynamodb-table"` with your DynamoDB table name


If these steps are skipped, Terraform initialization will fail.

Ensure the S3 bucket and DynamoDB table already exist before running `terraform init`.

---

## 🚀 Deployment Steps

### 1️⃣ Prerequisites

* Terraform installed
* AWS CLI configured
* Valid IAM credentials
* S3 bucket created for remote backend
* DynamoDB table created for state locking

Configure AWS credentials locally:

```
aws configure
```

Or use environment variables.

---

### 2️⃣ Initialize Terraform

```
terraform init
```

This configures the remote backend and downloads required providers.

---

### 3️⃣ Review Execution Plan

```
terraform plan
```

---

### 4️⃣ Apply Infrastructure

```
terraform apply
```

After successful deployment, Terraform will output:

* ALB DNS Name
* VPC ID
* Auto Scaling Group name
* Generated private key (for SSH access if needed via bastion or secure access path)

Access the application using:

```
http://<alb-dns-name>
```

You should see the Apache default page served from an EC2 instance running inside a private subnet and managed by the Auto Scaling Group.

---

## 🔐 Security Considerations

* No credentials stored in code
* `.gitignore` excludes sensitive files
* EC2 instances are not publicly accessible
* Inbound traffic restricted to ALB only
* SSH access should be controlled via bastion or restricted IP
* Remote state prevents state conflicts
* Unhealthy instances are automatically replaced

---

## 📊 Architectural Highlights

This project demonstrates:

* Infrastructure as Code (IaC)
* Private subnet architecture
* NAT Gateway integration
* Load balancing
* Elastic auto scaling
* High availability (Multi-AZ)
* Custom AMI usage
* Remote backend configuration
* Production-style Terraform modular structure
