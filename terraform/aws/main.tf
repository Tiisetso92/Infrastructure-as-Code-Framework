resource "aws_s3_bucket" "example" {
  bucket = "my-unique-example-bucket-12345"
  acl    = "private"

  tags = {
    Environment = "Dev"
    Project     = "IaC-Framework"
  }
}

output "bucket_id" {
  value = aws_s3_bucket.example.id
}


