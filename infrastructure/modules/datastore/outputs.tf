output "s3_static_site_bucket_domain_name" {
  description = "The static site S3 bucket regional domain name."
  value       = s3_bucket.static_site_bucket.bucket_regional_domain_name
}

output "s3_static_site_bucket_name" {
  description = "The static site S3 bucket name."
  value       = s3_bucket.static_site_bucket.bucket
}

output "s3_main_bucket_name" {
  description = "The main S3 bucket name."
  value       = s3_bucket.main_bucket.bucket
}

output "rds_master_user_secret_arn" {
  description = "Database master user secret ARN."
  value       = module.rds.db_instance_master_user_secret_arn
}

output "rds_address" {
  description = "The hostname of the RDS instance."
  value       = module.rds.db_instance_address
}

output "rds_port" {
  description = "The port on which the DB accepts connections."
  value       = module.rds.db_instance_port
}

output "rds_db_name" {
  description = "The database name."
  value       = module.rds.db_instance_name
}

output "rds_username" {
  description = "The master username for the database."
  value       = var.rds_username
}