resource "aws_subnet" "Sagittarius_public_subnets" {
    count = length(var.cidr_public_subnet)
    vpc_id = aws_vpc.sagittarius_aws_vpc.id 
    cidr_block = element(var.cidr_public_subnet, count.index)
    availability_zone = element(var.availability_zone, count.index)

    tags = {
        Name = "Subnet Public: public-subnet${count.index+1}"
    }
}

resource "aws_subnet" "Sagittarius_private_subnets" {
    count = length(var.cidr_private_subnet)
    vpc_id = aws_vpc.sagittarius_aws_vpc.id 
    cidr_block = element(var.cidr_private_subnet, count.index)
    availability_zone = element(var.availability_zone, count.index)

    tags = {
        Name = "Subnet Private: private-subnet${count.index+1}"
    }
}