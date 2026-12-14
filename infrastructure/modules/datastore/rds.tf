# https://registry.terraform.io/modules/terraform-aws-modules/rds/aws/latest
module "aws_rds" {
  source  = "terraform-aws-modules/rds/aws"
  version = "7.2.1"

  identifier = "${var.app}-${var.environment}-rds"

  engine            = "postgres"
  engine_version    = "17"
  instance_class    = var.rds_instance_class
  allocated_storage = 20
  family            = "postgres17"

  db_name  = var.rds_db_name
  username = var.rds_username
  port     = var.rds_port

  storage_encrypted = true

  skip_final_snapshot = true

  create_db_subnet_group = false # created in VPC
  db_subnet_group_name   = var.rds_db_subnet_group_name
  vpc_security_group_ids = [var.rds_security_group_id]

  manage_master_user_password = true # store passw in Secret Manager

  tags = merge(var.tags, {
    Name        = local.static_site_bucket_name
    Environment = var.environment
  })
}