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




// Create Two Web EC2 instance

resource "aws_instance" "web" {
  count =2

  ami               = "ami-0960c2f9139091f16"
  instance_type     = var.instance_type

  subnet_id = var.public_subnet_ids[count.index]

  vpc_security_group_ids = [
    var.web_security_group_id
  ]

  associate_public_ip_address = true

  user_data = <<-EOF
#!/bin/bash
set -e

dnf install -y nginx

cat > /etc/nginx/conf.d/default.conf <<'NGINX'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://${var.internal_alb_dns_name}:8080;

        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
NGINX

nginx -t
systemctl enable --now nginx
EOF



  metadata_options {
    http_endpoint   = "enabled"
    http_tokens     = "required"
  }

  tags = {
    Name            = "${var.project_name}--web-${count.index + 1}"
    Project         = var.project_name
    Tier            = "Web"
    Environment     = "dev"
    ManagedBy       = "Terraform"
  }
}



// Register EC2 instance with the ALB Target Group

resource "aws_lb_target_group_attachment" "web" {
  count = length(aws_instance.web)

  target_group_arn = var.web_target_group_arn
  target_id        = aws_instance.web[count.index].id
  port             = 80
}