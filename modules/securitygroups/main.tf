// Public ALB Security Group

resource "aws_security_group" "public_alb" {
  name        = "${var.project_name}-public-alb-sg"
  description = "Allow HTTP traffic from the internet"
  vpc_id      = var.vpc_id


  ingress {
    description = "Allow HTTP from internet"
    from_port   = var.web_port
    to_port     = var.web_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] 
  }

  tags = {
    Name    = "${var.project_name}-public-alb-sg"
    Project = var.project_name
  }
}





// Web EC2 Security Group 

resource "aws_security_group" "web_ec2" {
  name        = "${var.project_name}-web-ec2-sg"
  description = "Allow HTTP only from public ALB"
  vpc_id      = var.vpc_id


  ingress {
    description     = "Allow traffic from Public ALB"
    from_port       = var.web_port
    to_port         = var.web_port
    protocol        = "tcp"
    security_groups = [aws_security_group.public_alb.id]
  }

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["0.0.0.0/0"]
  }

  tags = {
    Name     = "${var.project_name}-web-ec2-sg"
    Project  = var.project_name

  }
}


// Internal ALB Security Group

resource "aws_security_group" "internal_alb" {
  name        = "${var.project_name}-internal-alb-sg"
  description = "Allow application traffic from Web EC2"
  vpc_id      = var.vpc_id


  ingress {
     description       = "Allow traffic from Web EC2"
     from_port         = var.app_port
     to_port           = var.app_port
     protocol          = "tcp"
     security_groups   = [aws_security_group.web_ec2.id] 
  } 

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["0.0.0.0/0"]
  }


  tags = {
    Name    = "${var.project_name}-internal-alb-sg"
    Project = var.project_name
  }
}




// Application EC2 Security Group

resource "aws_security_group" "app_ec2" {
  name          = "${var.project_name}-app-ec2-sg"
  description   = "Allow application traffic only from Internal ALB"
  vpc_id        = var.vpc_id



  ingress {
    description     = "Allow traffic from Internal ALB"
    from_port       = var.app_port
    to_port         = var.app_port
    protocol        = "tcp"
    security_groups = [aws_security_group.internal_alb.id]
  }


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-app-ec2-sg"
    Project     = var.project_name
  }
}



// Database Security Group Attachment

resource "aws_security_group" "database" {
  name        = "${var.project_name}-database-sg"
  description = "Allow MySQL access only from Application EC2"
  vpc_id      = var.vpc_id


  ingress {
    description     = "MySQL access from Application EC2"
    from_port       = var.db_port
    to_port         = var.db_port
    protocol        = "tcp"
    security_groups = [aws_security_group.app_ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-database-sg"
    Project     = var.project_name
    Tier        = "Database"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}