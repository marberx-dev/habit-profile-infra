resource "aws_s3_bucket" "upload" {
  bucket = var.upload_bucket_name

  tags = {
    Name = var.upload_bucket_name
  }
}

# Encrypt objects at rest
resource "aws_s3_bucket_server_side_encryption_configuration" "upload" {
  bucket = aws_s3_bucket.upload.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Public access settings: no ACL-based public access, allow policy-based public read
resource "aws_s3_bucket_public_access_block" "upload" {
  bucket = aws_s3_bucket.upload.id

  block_public_acls  = true
  ignore_public_acls = true

  # Allow this bucket to have a public bucket policy
  block_public_policy     = false
  restrict_public_buckets = false
}

# Bucket policy: public READ of objects only (no list/write/delete)
resource "aws_s3_bucket_policy" "upload_public_read" {
  bucket = aws_s3_bucket.upload.id

  depends_on = [aws_s3_bucket_public_access_block.upload]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowPublicReadOfObjects"
        Effect    = "Allow"
        Principal = "*"
        Action = [
          "s3:GetObject"
        ]

        Resource = "${aws_s3_bucket.upload.arn}/*"
      }
    ]
  })
}
