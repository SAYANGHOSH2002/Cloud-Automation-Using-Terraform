resource "aws_iam_role" "ec2_role" {
  name = "ec2-s3-restricted-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action    = "sts:AssumeRole"
        Effect    = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "s3_restricted_policy" {
  name        = "s3-restricted-policy"
  description = "Allows access to only one specific S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "s3:ListBucket",
          "s3:GetObject",
          "s3:PutObject"
        ]
        Resource = [
          aws_s3_bucket.my_secure_bucket.arn,
          "${aws_s3_bucket.my_secure_bucket.arn}/*"      
        ]
      }
    ]
  })
}

resource "aws_iam_role" "config_role" {
  name = "config-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = { Service = "config.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "config_role_policy" {
  name = "AWSConfigRolePolicy"
  role = aws_iam_role.config_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetBucketAcl",
          "s3:ListBucket",
          "s3:GetBucketLocation",
          "s3:PutObject"
        ]
        Resource = "*"
      },
      {
        Effect = "Allow",
        Action = [
          "config:*"
        ]
        Resource = "*"
      }
    ]
  })
}