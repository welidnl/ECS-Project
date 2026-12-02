resource "aws_ecs_cluster" "project-cluster" {
  name = "${var.project-name}-cluster"
}

resource "aws_ecs_cluster_capacity_providers" "project-cluster-cp" {
  cluster_name = aws_ecs_cluster.project-cluster.name

  capacity_providers = ["FARGATE"]
}


resource "aws_ecs_task_definition" "project-task-definition" {
  family                   = "my-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 1024
  memory                   = 3072
  execution_role_arn       = var.execution_role_arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "X86_64"
  }

  container_definitions = jsonencode([
    {
      name      = "genea-app"
      image     = "${aws_ecr_repository.project-ecr.repository_url}:${image_tag}"
      cpu       = 1024
      memory    = 3072
      essential = true
      portMappings = [
        {
          containerPort = 80
          protocol      = "tcp"
          appProtocol   = "HTTP"
        }

      ]
    }
  ])
}
