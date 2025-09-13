resource "aws_ecr_repository" "my_first_ecr_repo" {
    name = "my_first_repository"
    tags = {
        Name = "my_ecr"
    }
}