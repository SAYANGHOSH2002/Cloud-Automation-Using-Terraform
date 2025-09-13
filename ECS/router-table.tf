resource "aws_route_table" "my_router_table" {
    vpc_id = aws_vpc.my_aws_vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.public_internet_gateway.id
    }
    
    tags = {
        Name = "Router Table Public"
    }
}