variable "project_name" { type = string }
variable "lambda_zip_path" { type = string }
variable "s3_raw_bucket" { type = string }
variable "s3_raw_bucket_arn" { type = string }
variable "s3_processed_bucket" { type = string }
variable "s3_processed_bucket_arn" { type = string }
variable "dynamodb_datasets_table" { type = string }
variable "tags" { type = map(string); default = {} }
