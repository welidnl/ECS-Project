variable "project-name" {
  type        = string
  default     = "ecs-project-genea"
  description = "Name of the project used to tag resources"
}

variable "region" {
  type = string
}

variable "aws_ecr_repository" {
  type        = string
  description = "Defining the ECR"
}

variable "execution_role_arn" {
  type        = string
  description = "ARN of the ECS task execution role"
}

variable "ecr_repository_url" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "alb-sg-id" {
  type = string
}

variable "private-subnet-id" {
  type = string
}

variable "private-subnet2-id" {
  type = string
}

variable "target-group-arn" {
  type = string
}
