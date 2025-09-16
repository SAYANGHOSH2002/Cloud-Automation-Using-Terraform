resource "aws_vpc" "sagittarius_aws_vpc" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = "VPC_for_aws"
    }
}