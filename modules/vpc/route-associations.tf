// Public Web Subnet Associations

resource "aws_route_table_association" "web_a" {
    subnet_id      = aws_subnet.web_a.id
    route_table_id = aws_route_table.public.id 
}


resource "aws_route_table_association" "web_b" {
    subnet_id      = aws_subnet.web_b.id
    route_table_id = aws_route_table.public.id
}





// Private Application Subnet Association

resource "aws_route_table_association" "app-a" {
    subnet_id      = aws_subnet.app_a.id
    route_table_id = aws_route_table.app_a.id
}


resource "aws_route_table_association" "app-b" {
  subnet_id      = aws_subnet.app_b.id
  route_table_id = aws_route_table.app_b.id
}




// Private Database Association

resource "aws_route_table_association" "db_a" {
  subnet_id      = aws_subnet.db_a.id
  route_table_id = aws_route_table.database.id
}


resource "aws_route_table_association" "db_b" {
  subnet_id      = aws_subnet.db_b.id
  route_table_id = aws_route_table.database.id
}