output "alb_domain_name" {
  description = "The loadbalancer domain name."
  value       = module.alb.dns_name
}

output "alb_backend_target_group_arn" {
  description = "The resource name of the backend target group."
  value       = module.alb.target_groups["backend"].arn
}

output "vpc_private_subnet_ids" {
  description = "Private subnet IDs the ECS tasks run in."
  value       = module.vpc.private_subnets
}

output "alb_security_group_id" {
  value = module.alb.security_group_id
}

output "vpc_db_subnet_group_name" {
  description = "Name of database subnet group."
  value       = module.vpc.database_subnet_group_name
}

output "rds_security_group_id" {
  description = "Security group attached to the RDS instance."
  value       = security_group.rds.id
}