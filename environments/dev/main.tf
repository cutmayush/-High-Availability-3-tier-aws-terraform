# High Availability 3-Tier AWS Infrastructure
# Development Environment
# AWS infrastructure resources and modules
# will be added in the next steps.


module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr     = "10.0.0.0/16"
  project_name = "high-availability-3-tier"
}