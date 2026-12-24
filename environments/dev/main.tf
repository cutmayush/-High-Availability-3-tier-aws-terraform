# High Availability 3-Tier AWS Infrastructure
# Development Environment
# AWS infrastructure resources and modules
# will be added in the next steps.


module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr     = "10.0.0.0/16"
  project_name = "high-availability-3-tier"
}



module "securitygroups" {
  source = "../../modules/securitygroups"

  vpc_id       = module.vpc.vpc_id
  project_name = "high-availability-3-tier"

  web_port = 80
  app_port = 8080
}


module "public_alb" {
  source = "../../modules/alb"

  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.web_subnet_ids
  alb_security_group_id = module.securitygroups.public_alb_sg_id

  project_name = "high-availability-3-tier"
  web_port     = 80
}