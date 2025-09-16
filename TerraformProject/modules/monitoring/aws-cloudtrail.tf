resource "aws_cloudtrail" "main_trail" {
  depends_on = [aws_s3_bucket.trail_bucket]
  name                          = "main-trail"
  s3_bucket_name                = aws_s3_bucket.trail_bucket.id
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_log_file_validation    = true
}