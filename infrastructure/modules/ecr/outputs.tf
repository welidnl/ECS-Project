output "aws_ecr_repository" {
  value = aws_ecr_repository.project-ecr
}

output "ecr_repository_url" {
  value = aws_ecr_repository.project-ecr.repository_url
}
