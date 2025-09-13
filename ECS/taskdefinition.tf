resource "aws_ecs_task_definition" "my_task" {
    family = "my-first-task"
    container_definitions = <<DEFINITION
    [
        {
            "name": "my-first-task",
            "image": "${aws_ecr_repository.my_first_ecr_repo.repository_url}",
            "essential": true,
            "portMappings": [
            {
                "containerPort": 80,
                "hostPort": 80
            }
            ],
            "memory": 512,
            "cpu": 256,
            "networkMode": "awsvpc"
        }
    ]
    DEFINITION
    requires_compatibilities  = ["EC2"]
    network_mode              = "awsvpc"
    memory                    = 512
    execution_role_arn        = module.Iam1.iam_role_arn
    cpu                       = 256
}