resource "aws_subnet" "public_subnets" {
    count = length(var.cidr_public_subnet)
    vpc_id = aws_vpc.my_aws_vpc.id 
    cidr_block = element(var.cidr_public_subnet, count.index)
    availability_zone = element(var.availability_zone, count.index)

    tags = {
        Name = "Subnet Public: public-subnet${count.index+1}"
    }
}