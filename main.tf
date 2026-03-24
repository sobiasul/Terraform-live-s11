terraform {
  required_version = ">= 1.3.0"
}

provider "aws" {
  region = var.region
}

# -----------------------------
# VPC Module
# -----------------------------
module "vpc" {
  source        = "git::https://github.com/sobiasul/Terraform-aws-s11.git//modules/vpc?ref=main"
  vpc_cidr      = var.vpc_cidr
  environment   = var.environment
  ami_id        = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
}

# -----------------------------
# Bastion Module (EC2 app instance needs this security group for SSH ingress)
# -----------------------------
module "bastion" {
  source         = "git::https://github.com/sobiasul/Terraform-aws-s11.git//modules/bastion?ref=main"
  environment    = var.environment
  ami_id         = var.ami
  instance_type  = var.instance_type
  key_name       = var.key_name
  subnet_id      = module.vpc.public_subnet_id
  vpc_id         = module.vpc.vpc_id
  allowed_ssh_ip = var.allowed_ssh_ip
}

# -----------------------------
# EC2 Module
# -----------------------------
module "ec2" {
  source        = "git::https://github.com/sobiasul/Terraform-aws-s11.git//modules/ec2?ref=main"
  ami_id        = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = module.vpc.public_subnet_id
  vpc_id        = module.vpc.vpc_id
  bastion_sg_id = module.bastion.bastion_sg_id
  environment   = var.environment
}

# -----------------------------
# RDS Module
# -----------------------------
module "rds" {
  source      = "git::https://github.com/sobiasul/Terraform-aws-s11.git//modules/rds?ref=main"
  db_username = var.db_user
  db_password = var.db_password
  subnet_ids  = module.vpc.private_subnet_ids
  vpc_id      = module.vpc.vpc_id
  environment = var.environment
}

# -----------------------------
# S3 Module
# -----------------------------
module "s3" {
  source      = "git::https://github.com/sobiasul/Terraform-aws-s11.git//modules/s3?ref=main"
  environment = var.environment
}

# -----------------------------
# IAM Module
# -----------------------------
module "iam" {
  source      = "git::https://github.com/sobiasul/Terraform-aws-s11.git//modules/iam?ref=main"
  environment = var.environment
}

# -----------------------------
# ECR Module
# -----------------------------
module "ecr" {
  source      = "git::https://github.com/sobiasul/Terraform-aws-s11.git//modules/ecr?ref=main"
  environment = var.environment
}
