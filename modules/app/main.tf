// find the latest Amazon Linux 2023 AMI

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


// Created two private Application EC@ instances

resource "aws_instance" "app" {
  count = 2

  ami           = "ami-0960c2f9139091f16"
  instance_type = var.instance_type

   iam_instance_profile = var.iam_instance_profile_name

  subnet_id = var.app_subnet_ids[count.index]

  vpc_security_group_ids = [
    var.app_security_group_id
  ]

  associate_public_ip_address = false

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y nginx

    cat > /etc/nginx/conf.d/app.conf <<'NGINX'
    Sserver {
        listen 8080;
        server_name _;

        location / {
            default_type text/html;
            return 200 '<html><body><h1>Application Tier Running</h1><p>Served by an Application EC2 
instance.</p></body></html>';            
        }
    }
    NGINX

    systemctl enable nginx
    systemctl start nginx
  EOF

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }  


 tags = {
    Name        = "${var.project_name}-app-${count.index + 1}"
    Project     = var.project_name
    Tier        = "Application"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

// Register Application EC2 instance with Internal ALB Target Group

resource "aws_lb_target_group_attachment" "app" {
  count = length(aws_instance.app)

  target_group_arn = var.app_target_group_arn
  target_id        = aws_instance.app[count.index].id
  port             = 8080
}