resource "aws_vpc" "project-vpc" {
  cidr_block = var.vpc-cidr_block

  tags = {
    name = "${var.project-name}-vpc"
  }
}

resource "aws_subnet" "public-subnet1" {
  vpc_id            = aws_vpc.project-vpc.id
  cidr_block        = var.subnet1-cidr_block
  availability_zone = "eu-west-2a"

  tags = {
    name = "${var.project-name}-subnet1"
  }
}

resource "aws_subnet" "public-subnet2" {
  vpc_id            = aws_vpc.project-vpc.id
  cidr_block        = var.subnet2-cidr_block
  availability_zone = "eu-west-2b"

  tags = {
    name = "${var.project-name}-subnet2"
  }
}

