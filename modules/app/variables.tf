variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
}

variable "app_subnet_ids" {
  description = "IDs of private application subnets across two AZs"
  type        = list(string)
}

variable "app_security_group_id" {
  description = "Security group ID for Application EC2 instances"
  type        = string
}

variable "app_target_group_arn" {
  description = "ARN of the Internal ALB application target group"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for application servers"
  type        = string
  default     = "t3.micro"
}

variable "iam_instance_profile_name" {
  description = "IAM instance profile name for SSM access"
  type        = string
}