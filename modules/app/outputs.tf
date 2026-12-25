output "app_instance_ids" {
  description = "IDs of Application EC2 instance"
  value       = aws_instance.app[*].id
}


output "app_instance_private_ips" {
  description = "Private IP addresses of application EC2 instances"
  value       = aws_instance.app[*].private_ip
}