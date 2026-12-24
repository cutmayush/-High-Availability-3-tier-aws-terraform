variable "vpc_id" {
  description = "ID of the project VPC"
  type        = string
}


variable "public_subnet_ids" {
  description = "IDs of public web subnets across two AZs"
  type        = list(string)
}


variable "alb_security_group_id" {
  description = "Security group ID attached to the public ALB"
  type        = string
}


variable "project_name" {
  description = "Name of the Infrastructure project"
  type        = string
}


variable "web_port" {
  description = "Port used by the  web application"
  type        = number
}
