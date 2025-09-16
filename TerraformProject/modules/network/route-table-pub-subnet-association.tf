resource "aws_route_table_association" "public_subnet_association" {
  count = length(var.cidr_public_subnet)
  depends_on = [aws_subnet.Sagittarius_public_subnets, aws_route_table.Sagittarius_public_router_table]
  subnet_id      = element(aws_subnet.Sagittarius_public_subnets[*].id, count.index)
  route_table_id = aws_route_table.Sagittarius_public_router_table.id
}


resource "aws_route_table_association" "private_subnet_association" {
  count = length(var.cidr_private_subnet)
  depends_on = [aws_subnet.Sagittarius_private_subnets, aws_route_table.Sagittarius_private_router_table]
  subnet_id      = element(aws_subnet.Sagittarius_private_subnets[*].id, count.index)
  route_table_id = aws_route_table.Sagittarius_private_router_table[count.index].id
}