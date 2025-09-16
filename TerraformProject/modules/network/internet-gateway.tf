resource "aws_internet_gateway" "public_internet_gateway" {
    vpc_id = aws_vpc.sagittarius_aws_vpc.id
    tags = {
        Name = "AWS_public_gateway_for_our_vpc"
    }
}