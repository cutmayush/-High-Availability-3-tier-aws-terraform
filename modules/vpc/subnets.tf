// Web subnet — Availability Zone A
resource "aws_subnet" "web_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-web-subnet-a"
    Tier = "Web"
  }
}



// Web subnet - Availability Zone B

resource "aws_subnet" "web_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.4.0/24"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-web-subnet-b"
    Tier = "Web"
  }
}



// Application subnet - Availability Zone A

resource "aws_subnet" "app_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-app-subnet-a"
    Tier = "Application"
  }
}



// Application subnet - availability Zone B

resource "aws_subnet" "app_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.5.0/24"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-app-subnet-b"
    Tier = false
  }
}


// Database subnet - availability Zone A

resource "aws_subnet" "db_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.3.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-db-subnet-a"
    Tier = "Database"
  }
}


// Database subnet - availability Zone B

resource "aws_subnet" "db_b" {
    vpc_id                = aws_vpc.main.id
    cidr_block            = "10.0.3.0/24"
    availability_zone     = data.aws_availability_zones.available.names[1]
    map_public_ip_on_launch = false

    tags = {
      Name = "${var.project_name}-db-subnet-b"
      Tier = "Database"
   }    
}