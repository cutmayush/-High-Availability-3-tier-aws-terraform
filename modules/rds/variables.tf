variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
}


variable "db_subnet_ids" {
  description = "Private database subnet IDs across two Availability Zones"
  type        = list(string)
}


variable "db_sg_id" {
  description = "Database Security Group ID"
  type        = string
}


variable "db_name" {
  description = "Initial MySQL database name"
  type        = string
  default     = "appdb"
}


variable "db_username" {
  description = "Master database username"
  type        = string
  default     = "dbadmin"
}


variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

