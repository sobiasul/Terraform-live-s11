# Terraform Live Deployment - S11

This repository is the **live deployment configuration** for AWS infrastructure, using reusable modules from [Terraform-aws-s11](https://github.com/sobiasul/Terraform-aws-s11.git).

---

## 📌 Project Overview

This repo provisions AWS resources using Terraform modules stored in another repository. It includes:

- VPC with public and private subnets
- EC2 instances
- Bastion host for SSH access
- RDS database
- S3 bucket for Terraform remote state
- ECR repository for Docker images
- IAM roles and policies

The modules themselves are maintained in the **Terraform-aws-s11** repository.

---

## 📂 Repository Structure
