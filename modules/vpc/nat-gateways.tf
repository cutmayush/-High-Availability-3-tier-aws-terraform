// Elastic IP for NAT Gateway A

resource "aws_eip" "nat_a" {
  domain = "vpc"

  tags = {
    Name        = "${var.project_name}-nat-eip-a"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}





// Elastic IP for NAT Gateway B

resource "aws_eip" "nat_b" {
  domain = "vpc"

  tags = {
    Name        = "${var.project_name}-nat-eip-b"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}



// NAT Gateway A  - Availability Zone A

resource "aws_nat_gateway" "nat_a" {
  allocation_id = aws_eip.nat_a.id
  subnet_id     = aws_subnet.web_a.id

  tags = {
    Name        = "${var.project_name}-nat-gateway-a"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}


// NAT Gateway B - Availability zone B

resource "aws_nat_gateway" "nat_b" {
    allocation_id = aws_eip.nat_b.id
    subnet_id     = aws_subnet.web_b.id
    
    tags = {
        Name        = "${var.project_name}-nat-gateway-b"
        Environment = "dev"
        ManagedBy   = "Terraform"
    }
} 