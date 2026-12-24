// Public Application Load Balancer

resource "aws_lb" "public" {
  name               = "ha3tier-public-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups    = [var.alb_security_group_id]
  subnets            = var.public_subnet_ids

  tags = {
    Name        = "${var.project_name}-public-alb"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}



// web Target Groups

resource "aws_lb_target_group" "web" {
  name        = "ha3tier-web-tg"
  port        = var.web_port
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = var.vpc_id

  health_check {
    enabled             = true
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name        = "${var.project_name}-web-tg"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}


// HTTP Listener

resource "aws_lb_listener" "http" {
    load_balancer_arn = aws_lb.public.arn
    port              = 80
    protocol          = "HTTP"
    
    default_action {
        type             = "forward"
        target_group_arn = aws_lb_target_group.web.arn
    }
}