output "aws_ecr_repository" {
  value = aws_ecr_repository.ecr
}

output "ecr_repository_url" {
  value = aws_ecr_repository.ecr.repository_url
}
