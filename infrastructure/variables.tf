variable "app" {
  description = "The name of the app."
  type        = string
  default     = "bimlens"
}

variable "environment" {
  description = "The name of the environment, e.g. dev, staging or prod."
  type        = string
}

variable "region" {
  description = "The region for all the resources."
  type        = string
}