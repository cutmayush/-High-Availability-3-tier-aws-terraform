variable "project_name" {
  description = "Name Of the infrastructure project"
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs of public web subnets across two AZs"
  type        = list(string)
}


variable "web_security_group_id" {
  description = "Security groupID for web EC@ instances"
  type        = string
}


variable "web_target_group_arn" {
  description = "ARN of the public ALB web target group"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the web server"
  type        = string
  default     = "t3.micro"
}

variable "internal_alb_dns_name" {
  description = "DNS name of the internal Application Load Balancer"
  type        = string
}