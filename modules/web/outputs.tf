output "web_instance_ids" {
  description = "IDs of the Web EC2 instances"
  value       = aws_instance.web[*].id
}

output "web_instance_private_ips" {
  description = "Private IP addresses of Web EC2 instances"
  value       = aws_instance.web[*].private_ip
}

output "web_instance_public_ips" {
  description = "Public IP addresses of Web EC2 instances"
  value       = aws_instance.web[*].public_ip
}