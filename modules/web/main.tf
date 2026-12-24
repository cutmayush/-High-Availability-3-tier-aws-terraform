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

  ami               = data.aws_ami.amazon_linux.id
  instance_type     = var.instance_type

  subnet_id = var.public_subnet_ids[count.index]

  vpc_security_group_ids = [
    var.web_security_group_id
  ]

  associate_public_ip_address = true

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y nginx
    systemctl enable nginx
    systemctl start nginx

    cat > /usr/share/nginx/html/index.html <<'HTML'
    <html>
      <head><title>High Availability Project</title></head>
      <body>
        <h1>High Availability 3-Tier AWS Project</h1>
        <h2>Web Server Running Successfully!</h2>
        <p>Served by an Amazon Linux EC2 instance with Nginx.</p>
      </body>
    </html>
    HTML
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