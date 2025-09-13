resource "aws_ecs_cluster" "my_ecs_cluster" {
  name = "black-hart"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}