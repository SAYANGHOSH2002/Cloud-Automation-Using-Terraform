resource "aws_s3_bucket" "my_secure_bucket" {
  bucket = "my-secure-bucket-8999"

  tags = {
    Name = "Secure Bucket"
  }
}

resource "aws_s3_bucket_versioning" "my_secure_bucket_versioning" {
  bucket = aws_s3_bucket.my_secure_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
