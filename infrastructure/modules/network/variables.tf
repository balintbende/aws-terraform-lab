variable "app" {
  description = "The name of the app."
  type        = string
}

variable "environment" {
  description = "The name of the environment, e.g. dev."
  type        = string
}

variable "vpc_azs" {
  description = "Availability zones for VPC."
  type        = list(string)
}

variable "vpc_cidr" {
  description = "CIDR block for VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_private_subnets" {
  description = "Private subnets for VPC."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "vpc_public_subnets" {
  description = "Public subnets for VPC."
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}

variable "vpc_db_subnets" {
  description = "Private subnets for DB."
  type        = list(string)
  default     = ["10.0.201.0/24", "10.0.202.0/24"]
}

variable "rds_port" {
  description = "The port on which the DB accepts connections."
  type        = number
}

variable "vpc_enable_nat_gateway" {
  description = "Enable NAT gateway for VPC"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to resources created by this module."
  type        = map(string)
  default = {
    Terraform = "true"
  }
}

variable "cdn_header_secret" {
  description = "The custom header secret."
  type        = string
}
