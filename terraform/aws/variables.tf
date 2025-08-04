variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
  default     = "my-unique-example-bucket-12345"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "IaC-Framework"
}

