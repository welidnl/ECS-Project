output "vpc_id" {
  value = aws_vpc.project-vpc.id
}

output "subnet1-id" {
  value = aws_subnet.public-subnet1.id
}

output "subnet2-id" {
  value = aws_subnet.public-subnet2.id
}
