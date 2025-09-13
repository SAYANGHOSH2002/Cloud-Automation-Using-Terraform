resource "aws_vpc" "my_aws_vpc" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = "my_VPC_for_aws"
    }
}