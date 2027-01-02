# High Availability 3-Tier AWS Infrastructure
# Development Environment
# AWS infrastructure resources and modules
# will be added in the next steps.

// Attached VPC Module

module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr     = "10.0.0.0/16"
  project_name = "high-availability-3-tier"
}



// Attached Security group Module

module "securitygroups" {
  source = "../../modules/securitygroups"

  vpc_id       = module.vpc.vpc_id
  project_name = "high-availability-3-tier"

  web_port = 80
  app_port = 8080
  db_port  = 3306
}


// Attached Public Application Load Balancer

module "public_alb" {
  source = "../../modules/alb"

  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.web_subnet_ids
  alb_security_group_id = module.securitygroups.public_alb_sg_id

  project_name = "high-availability-3-tier"
  web_port     = 80
}


// Attached Web Module

module "web" {
  source = "../../modules/web"

  project_name = "high-availability-3-tier"

  public_subnet_ids     = module.vpc.web_subnet_ids
  web_security_group_id = module.securitygroups.web_ec2_sg_id
  web_target_group_arn  = module.public_alb.web_target_group_arn

  internal_alb_dns_name = module.internal_alb.internal_alb_dns_name

  instance_type = "t3.micro"
}



// Attached Internal Application Load Balancer

module "internal_alb" {
  source = "../../modules/internalalb"

  vpc_id = module.vpc.vpc_id

  app_subnet_ids = module.vpc.app_subnet_ids

  internal_alb_security_group_id = module.securitygroups.internal_alb_sg_id


  project_name = "high-availability-3-tier"
  app_port     = 8080
}




// Attached App Module

module "app" {
  source = "../../modules/app"

  project_name = "high-availability-3-tier"

  app_subnet_ids        = module.vpc.app_subnet_ids
  app_security_group_id = module.securitygroups.app_ec2_sg_id
  app_target_group_arn  = module.internal_alb.app_target_group_arn

  instance_type = "t3.micro"

  iam_instance_profile_name = module.iam.ec2_ssm_instance_profile_name
}


// RDS Database subnet Group Module

module "rds" {
  source = "../../modules/rds"

  project_name = "high_availability-3-tier"


  db_subnet_ids = module.vpc.db_subnet_ids

  db_sg_id = module.securitygroups.db_sg_id

  db_name     = "appdb"
  db_username = "dbadmin"
}



// Attach The IAM MOdule

module "iam" {
  source = "../../modules/iam"

  project_name = "high-availability-3-tier"
}