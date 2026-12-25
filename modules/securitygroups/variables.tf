// Here We Configure Variable

variable "vpc_id" {
  description = "ID of the project VPC"
  type        = string        
}


variable "web_port" {
  description = "HTTP port for the web tier"
  type        = number
}


variable "app_port" {
  description = "Application communication port"
  type        = number    
}


variable "project_name" {
  description = "Name of the Infrastructure Project"
  type        = string
}


variable "db_port" {
  description = "MySQL database communication port"
  type        = number
}