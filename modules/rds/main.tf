resource "aws_db_subnet_group" "main" {
  name          = "${var.project_name}-db-subnet-group"
  description   = "Private database subnet group across two AZ"


  subnet_ids = var.db_subnet_ids

   tags = {
    Name        = "${var.project_name}-db-subnet-group"
    Project     = var.project_name
    Tier        = "Database"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}



// Amazon RDS Mysql - Multi-AZ Database

resource "aws_db_instance" "mysql" {



  # Database Identifier
  identifier = "ha3tiermysql-db"


  # Database Engine
  engine         = "mysql"
  instance_class = var.db_instance_class 



  # Database Configuration
  db_name   = var.db_name
  username  = var.db_username
  port      = 3306



  # Storage Configuration
  allocated_storage  = 20
  storage_type       = "gp3"
  storage_encrypted  = true

  # Network Configuration
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.db_sg_id]
  publicly_accessible    = false


  # High Availability
  multi_az = true



  # Backup Configuration
  backup_retention_period  = 7
  copy_tags_to_snapshot    = true


  # Maintenance
  auto_minor_version_upgrade = true

  # Credential management
  manage_master_user_password = true


  # Deletion protection
  deletion_protection  = true
  skip_final_snapshot  = false
  final_snapshot_identifier = "ha3tier-mysql-final-snapshot"



  tags = {
    Name        = "${var.project_name}-mysql-db"
    Project     = var.project_name
    Tier        = "Database"
    Environment = "dev"
    ManagedBy   = "Terraform"
    
  }
}