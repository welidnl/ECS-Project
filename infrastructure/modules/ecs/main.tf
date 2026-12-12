resource "aws_ecs_cluster" "cluster" {
  name = "${var.project-name}-cluster"
}

resource "aws_ecs_cluster_capacity_providers" "cluster-cp" {
  cluster_name = aws_ecs_cluster.cluster.name

  capacity_providers = ["FARGATE"]
}

resource "aws_security_group" "app-sg" {
  name   = "app-sg"
  vpc_id = var.vpc_id

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = aws_security_group.app-sg.id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocol                  = "tcp"
  referenced_security_group_id = var.alb-sg-id
}

resource "aws_vpc_security_group_egress_rule" "alb_to_app" {
  security_group_id            = var.alb-sg-id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.app-sg.id
}

resource "aws_cloudwatch_log_group" "app" {
  name              = "/ecs/${var.project-name}"
  retention_in_days = 30

  tags = {
    Name = "${var.project-name}-logs"
  }
}

resource "aws_ecs_task_definition" "project-task-definition" {
  family                   = "my-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 1024
  memory                   = 3072
  execution_role_arn       = var.execution_role_arn

  tags = {
    name = "${var.project-name}-task-definition"
  }

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "X86_64"
  }

  container_definitions = jsonencode([
    {
      name      = "genea-app"
      image     = "${var.ecr_repository_url}:latest"
      essential = true
      portMappings = [
        {
          containerPort = 8080
          protocol      = "tcp"
          appProtocol   = "http"
        }

      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = aws_cloudwatch_log_group.app.name
          awslogs-region        = var.region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
}

resource "aws_ecs_service" "app-service" {
  name            = "${var.project-name}-service"
  cluster         = aws_ecs_cluster.cluster.id
  task_definition = aws_ecs_task_definition.project-task-definition.arn
  launch_type     = "FARGATE"
  desired_count   = 1


  network_configuration {
    subnets          = [var.private-subnet-id, var.private-subnet2-id]
    security_groups  = [aws_security_group.app-sg.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.target-group-arn
    container_name   = "genea-app"
    container_port   = 8080
  }

}

