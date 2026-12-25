// Create Internal Application Load Balancer

resource "aws_lb" "internal" {
  name               = "ha3tier-internal-alb"
  internal           = true
  load_balancer_type = "application"

  security_groups    = [
    var.internal_alb_security_group_id
  ] 

  subnets = var.app_subnet_ids

  tags = {
    Name            = "ha3tier-internal-alb"
    Project         = var.project_name
    Environment     = "dev"
    ManagedBy       = "Terraform"
  }
}



// Create Application Target Group

resource "aws_lb_target_group" "app" {
  name              = "ha3tier-app-tg"
  port              = var.app_port
  protocol          = "HTTP"
  target_type       = "instance"
  vpc_id            = var.vpc_id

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
    Name            = "ha3tier-app-tg"
    Project         = var.project_name
    Environment     = "dev"
    ManagedBy       = "Terraform"
  }
}


// Create internal ALB Listener

resource "aws_lb_listener" "app" {
  load_balancer_arn = aws_lb.internal.arn
  port              = var.app_port
  protocol          = "HTTP"


  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}