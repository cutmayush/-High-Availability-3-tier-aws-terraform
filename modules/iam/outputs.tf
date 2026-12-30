output "ec2_ssm_instance_profile_name" {
  description = "IAM instance profile name for EC2 SSM access"
  value       = aws_iam_instance_profile.ec2_ssm_profile.name
}