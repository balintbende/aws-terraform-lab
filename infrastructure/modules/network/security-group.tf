resource "aws_security_group" "rds" {
  name        = "${var.app}-${var.environment}-sg-rds"
  description = "Postgres access from the ECS private subnets"
  vpc_id      = module.aws_vpc.vpc_id

  tags = merge(var.tags, {
    Name        = "${var.app}-${var.environment}-sg-rds"
    Environment = var.environment
  })
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_private_subnets" {
  for_each = toset(module.aws_vpc.private_subnets_cidr_blocks)

  security_group_id = aws_security_group.rds.id
  description       = "Postgres from ${each.value}"

  cidr_ipv4   = each.value
  ip_protocol = "tcp"
  from_port   = var.rds_port
  to_port     = var.rds_port
}
