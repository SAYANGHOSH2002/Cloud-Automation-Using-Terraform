resource "aws_ecs_service" "my_first_services" {
  name              = "my-first-service"
  cluster           = aws_ecs_cluster.my_ecs_cluster.id
  task_definition   = aws_ecs_task_definition.my_task.arn
  launch_type       = "EC2"
  scheduling_strategy = "REPLICA"
  desired_count     = 1

  network_configuration {
    subnets          = [for sn in aws_subnet.public_subnets : sn.id]
    assign_public_ip = false
  }
}