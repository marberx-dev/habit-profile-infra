variable "aws_region" {
  description = "AWS region for all resources"
  type        = string
  default     = "ap-south-2"
}

variable "upload_bucket_name" {
  description = "S3 bucket used to upload files"
  type        = string
  default     = "marberx-habit-infra"
}
