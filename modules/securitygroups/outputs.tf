// Here We Exported Security Groups IDs

output "public_alb_sg_id" {
  value = aws_security_group.public_alb.id
}


output "web_ec2_sg_id" {
  value = aws_security_group.web_ec2.id
}


output "internal_alb_sg_id" {
  value = aws_security_group.internal_alb.id
}


output "app_ec2_sg_id" {
  value = aws_security_group.app_ec2.id
}


output "db_sg_id" {
  description = "Database Security Group ID"
  value       = aws_security_group.database.id
}