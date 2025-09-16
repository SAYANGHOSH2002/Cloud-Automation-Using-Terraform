resource "aws_config_configuration_recorder" "recorder" {
  name     = "config-recorder"
  role_arn = var.config_role_arn
}

resource "aws_config_config_rule" "s3_encrypted" {
  name = "s3-bucket-encryption-enabled"

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_SERVER_SIDE_ENCRYPTION_ENABLED"
  }
}