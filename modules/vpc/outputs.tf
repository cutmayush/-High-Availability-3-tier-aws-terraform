output "web_subnet_ids" {
  description = "ID of public web subnets"
  value = [
    aws_subnet.web_a.id,
    aws_subnet.web_b.id
   ]
}



output "app_subnet_ids" {
  description = "IDs of private application subnets"
  value = [
    aws_subnet.app_a.id,
    aws_subnet.app_b.id
   ]
}


output "db_subnet_ids" {
  description = "IDs of private database subnets"
  value = [
    aws_subnet.db_a.id,
    aws_subnet.db_b.id
   ]
}



output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}