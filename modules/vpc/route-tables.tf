// Public Route Table

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name           = "${var.project_name}-public-rt"
    Tier           = "Web"
    Environment    = "dev"
    ManagedBy      = "Terraform"
  }
}



// Private Application Route Table AV-Z = A

resource "aws_route_table" "app_a" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name            = "${var.project_name}-app-a-rt"
    Tier            = "Application"
    Environment     = "dev"
    MangedBy        = "Terraform"
  }    
}


// Private Application Route Table AV-Z = B

resource "aws_route_table" "app_b" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name            = "${var.project_name}-app-b-rt"
    Tier            = "Application"
    Environment     = "dev"
    ManagedBy       = "Terraform"
  }
}


// Private Database Route Table

resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name            = "${var.project_name}-database-rt"
    Tier            = "Database"
    Environment     = "dev"
    ManagedBy       = "Terraform"
  }
}