variable "project-name" {
  type        = string
  default     = "ecs-project-genea"
  description = "Name of the project used to tag resources"
}

variable "vpc_id" {
  type = string
}

variable "subnet1-id" {
  type = string
}

variable "subnet2-id" {
  type = string
}

variable "aws_acm_certificate" {
  type = string
}

variable "app-sg" {
  type = string
}
