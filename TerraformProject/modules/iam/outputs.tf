output "developer_user_arn" {
  value = aws_iam_user.developer.arn
  description = "ARN of the IAM developer user"
}

output "config_role_arn" {
  value = aws_iam_role.config_role.arn
  description = "ARN of the IAM developer user"
}