variable "app" {
  description = "The name of the app."
  type        = string
}

variable "environment" {
  description = "The name of the environment, e.g. dev."
  type        = string
}

variable "rds_instance_class" {
  description = "The instance type of the RDS instance."
  type        = string
}

variable "rds_port" {
  description = "The port on which the DB accepts connections."
  type        = number
}

variable "rds_username" {
  description = "Master username for the DB."
  type        = string
  default     = "postgres"
}

variable "rds_db_name" {
  description = "Name of the DB."
  type        = string
}

variable "rds_security_group_id" {
  description = "Security group to attach to the RDS instance."
  type        = string
}

variable "rds_db_subnet_group_name" {
  description = "Name of DB subnet group."
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources created by this module."
  type        = map(string)
  default = {
    Terraform = "true"
  }
}