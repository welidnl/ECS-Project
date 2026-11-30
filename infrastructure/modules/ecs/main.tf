resource "aws_ecs_cluster" "project-cluster" {
  name = "${var.project-name}-cluster"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}
