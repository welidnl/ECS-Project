output "aws_execution_role" {
  description = "ARN of the ECS task exection role"
  value       = aws_iam_role.project_task_execution.arn
}
