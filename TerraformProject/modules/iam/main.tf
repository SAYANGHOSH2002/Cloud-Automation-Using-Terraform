resource "aws_iam_user" "developer" {
  name = "developer-user"
  tags = {
    Role = "Developer"
  }
}

resource "aws_iam_policy" "developer_readonly_policy" {
  name        = "developer-readonly-policy"
  description = "Allows read-only access to EC2 describe actions"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "ec2:Describe*"
        ]
        Resource = "*"
      }
    ]
  })
}

# Attach policy to user
resource "aws_iam_user_policy_attachment" "developer_attach" {
  user       = aws_iam_user.developer.name
  policy_arn = aws_iam_policy.developer_readonly_policy.arn
}