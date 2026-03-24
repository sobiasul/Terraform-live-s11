output "vpc_id" {
  value = module.vpc.vpc_id
}

output "ec2_instance_id" {
  value = module.ec2.instance_id
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "s3_bucket_name" {
  value = module.s3.bucket_name
}

output "bastion_public_ip" {
  value = module.bastion.public_ip
}

output "ecr_repository_url" {
  value = module.ecr.repository_url
}
