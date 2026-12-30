resource "aws_iam_role" "ec2_ssm_role" {
  name  = "${var.project_name}-ec2-ssm-role"

  // Allow EC2 instances to assume this role

  assume_role_policy = jsonencode({
  "Version" = "2012-10-17"

  "Statement" = [
    {
      "Effect" = "Allow"

      "Principal" = {
        "Service" = "ec2.amazonaws.com"
      }

      "Action" = "sts:AssumeRole"
    }
  ]
})
}

// Attach AWS managed SSM permissions

resource "aws_iam_role_policy_attachment" "ssm" {
    role = aws_iam_role.ec2_ssm_role.name

     policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

// IAM Instance Profile for EC2

resource "aws_iam_instance_profile" "ec2_ssm_profile" {
    name = "${var.project_name}-ec2-ssm-profile"
    role = aws_iam_role.ec2_ssm_role.name
}