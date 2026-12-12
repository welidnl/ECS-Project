variable "project-name" {
  type        = string
  default     = "ecs-project-genea"
  description = "Name of the project used to tag resources"
}

variable "vpc-cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet1-cidr_block" {
  type    = string
  default = "10.0.0.0/24"
}

variable "subnet2-cidr_block" {
  type    = string
  default = "10.0.1.0/24"
}

variable "private-subnet-cidr_block" {
  type    = string
  default = "10.0.2.0/24"
}

variable "private-subnet2-cidr_block" {
  type    = string
  default = "10.0.3.0/24"
}

variable "rt-cidr_block" {
  type    = string
  default = "0.0.0.0/0"
}
