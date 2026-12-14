# https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws/latest
module "aws_vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  name = "${var.app}-${var.environment}-vpc"
  cidr = var.vpc_cidr

  azs             = var.vpc_azs
  private_subnets = var.vpc_private_subnets
  public_subnets  = var.vpc_public_subnets

  enable_nat_gateway = var.vpc_enable_nat_gateway
  single_nat_gateway = true

  create_database_subnet_group       = true
  create_database_subnet_route_table = true
  database_subnets                   = var.vpc_db_subnets

  tags = merge(var.tags, {
    Name        = "${var.app}-${var.environment}-sg-rds"
    Environment = var.environment
  })
}