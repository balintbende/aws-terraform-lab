output "aws_alb_domain_name" {
  description = "The loadbalancer domain name."
  value       = module.aws_alb.dns_name
}

output "aws_alb_backend_target_group_arn" {
  description = "The resource name of the backend target group."
  value       = module.aws_alb.target_groups["backend"].arn
}

output "aws_vpc_private_subnet_ids" {
  description = "Private subnet IDs the ECS tasks run in."
  value       = module.aws_vpc.private_subnets
}

output "aws_alb_security_group_id" {
  value = module.aws_alb.security_group_id
}

output "aws_vpc_db_subnet_group_name" {
  description = "Name of database subnet group."
  value       = module.aws_vpc.database_subnet_group_name
}

output "aws_rds_security_group_id" {
  description = "Security group attached to the RDS instance."
  value       = aws_security_group.rds.id
}