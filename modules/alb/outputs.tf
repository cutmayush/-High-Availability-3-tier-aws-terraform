output "public_alb_id" {
  description = "ID of the public Application Load Balancer"
  value       = aws_lb.public.id
}

output "public_alb_dns_name" {
  description = "DNS name used to access the public ALB"
  value       = aws_lb.public.dns_name
}

output "web_target_group_arn" {
  description = "ARN of the web target group"
  value       = aws_lb_target_group.web.arn
}