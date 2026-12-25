output "internal_alb_id" {
  description = "ID of the internal Application Load Balancer"
  value       = aws_lb.internal.id
}

output "internal_alb_dns_name" {
  description = "Private DNS name of the internal ALB"
  value       = aws_lb.internal.dns_name
}

output "app_target_group_arn" {
  description = "ARN of the application target group"
  value       = aws_lb_target_group.app.arn
}