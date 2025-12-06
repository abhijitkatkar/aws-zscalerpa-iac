resource "aws_s3_bucket" "security_bucket" {
  provider = aws.security
  bucket   = "test-security-bucket-${random_id.security.hex}"
  # no ACL or aws_s3_bucket_acl resource needed
}

resource "aws_s3_bucket" "dev_bucket" {
  provider = aws.dev
  bucket   = "test-dev-bucket-${random_id.dev.hex}"
}

resource "aws_s3_bucket" "prod_bucket" {
  provider = aws.prod
  bucket   = "test-prod-bucket-${random_id.prod.hex}"
}


