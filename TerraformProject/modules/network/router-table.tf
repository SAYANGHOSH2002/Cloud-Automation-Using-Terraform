resource "aws_route_table" "Sagittarius_public_router_table" {
    vpc_id = aws_vpc.sagittarius_aws_vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.public_internet_gateway.id
    }
    
    tags = {
        Name = "Router Table Public"
    }
}

resource "aws_route_table" "Sagittarius_private_router_table" {
    count = length(var.cidr_private_subnet)
    vpc_id = aws_vpc.sagittarius_aws_vpc.id
    depends_on = [aws_nat_gateway.nat_gateway]
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat_gateway[count.index].id
    }
    
    tags = {
        Name = "Router Table Private"
    }
}