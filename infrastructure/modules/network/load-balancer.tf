data "aws_ec2_managed_prefix_list" "cloudfront" {
  name = "com.amazonaws.global.cloudfront.origin-facing"
}

# https://registry.terraform.io/modules/terraform-aws-modules/alb/aws/latest
module "aws_alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "10.5.1"

  name               = "${var.app}-${var.environment}-alb"
  load_balancer_type = "application"
  security_groups    = [module.aws_vpc.default_security_group_id]
  vpc_id             = module.aws_vpc.vpc_id
  subnets            = module.aws_vpc.public_subnets

  enable_deletion_protection = false # this must be true on prod

  security_group_ingress_rules = {
    all_http = {
      from_port      = 80
      to_port        = 80
      ip_protocol    = "tcp"
      description    = "HTTP from Cloudfront"
      prefix_list_id = data.aws_ec2_managed_prefix_list.cloudfront.id
    }
  }

  security_group_egress_rules = {
    backend = {
      from_port   = 3000
      to_port     = 3000
      ip_protocol = "tcp"
      description = "To backend"
      cidr_ipv4   = var.vpc_cidr
    }
  }

  listeners = {
    http = {
      port     = 80
      protocol = "HTTP"

      fixed_response = {
        content_type = "text/plain"
        message_body = "Forbidden"
        status_code  = "403"
      }

      rules = {
        cloudfront = {
          priority = 100
          actions  = [{ forward = { target_group_key = "backend" } }]
          conditions = [
            { path_pattern = { values = ["/api/*"] } },
            { http_header = { http_header_name = "X-CloudFront-Secret", values = [var.cdn_header_secret] } }
          ]
        }
      }
    }
  }

  target_groups = {
    backend = {
      protocol          = "HTTP"
      port              = 3000
      target_type       = "ip"
      create_attachment = false
    }
  }

  tags = merge(var.tags, {
    Name        = "${var.app}-${var.environment}-alb"
    Environment = var.environment
  })
}