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

resource "aws_internet_gateway" "project-igw" {
  vpc_id = aws_vpc.project-vpc.id
}

resource "aws_route_table" "project-rt" {
  vpc_id = aws_vpc.project-vpc.id

  route {
    cidr_block = var.rt-cidr_block
    gateway_id = aws_internet_gateway.project-igw.id
  }

  tags = {
    name = "${var.project-name}-rt"
  }
}

resource "aws_route_table_association" "rt_subnet1_assoc" {
  subnet_id      = aws_subnet.public-subnet1.id
  route_table_id = aws_route_table.project-rt.id
}

resource "aws_route_table_association" "rt_subnet2_assoc" {
  subnet_id      = aws_subnet.public-subnet2.id
  route_table_id = aws_route_table.project-rt.id
}



