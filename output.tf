
################
# Simple outputs
################

output "upload_bucket_name" {
  description = "S3 bucket used to upload files"
  value       = aws_s3_bucket.upload.bucket
}

output "upload_bucket_arn" {
  description = "ARN of the upload bucket"
  value       = aws_s3_bucket.upload.arn
}
