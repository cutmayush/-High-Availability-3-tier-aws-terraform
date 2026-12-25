variable "vpc_id" {
  description = "IDs of the project VPC"
  type        = string
}

variable "app_subnet_ids" {
  description = "IDs of private application subnets across two AZs"
  type        = list(string)
}

variable "internal_alb_security_group_id" {
  description = "Security group ID for the internal ALB"
  type        = string
}


variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
}

variable "app_port" {
  description = "Application communication port"
  type        = number
}