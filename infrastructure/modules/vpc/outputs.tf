output "vpc_id" {
  value = aws_vpc.vpc.id
}

output "subnet1-id" {
  value = aws_subnet.public-subnet1.id
}

output "subnet2-id" {
  value = aws_subnet.public-subnet2.id
}

output "private-subnet-id" {
  value = aws_subnet.private-subnet.id
}

output "private-subnet2-id" {
  value = aws_subnet.private-subnet2.id
}

