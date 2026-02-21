variable "project_name" { type = string }
variable "aws_region" { type = string }
variable "vpc_id" { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "ecr_repository_url" { type = string }
variable "s3_raw_bucket" { type = string }
variable "s3_processed_bucket" { type = string }
variable "alb_target_group_arn" { type = string }
variable "alb_security_group_id" { type = string }
variable "api_cpu" { type = number; default = 512 }
variable "api_memory" { type = number; default = 1024 }
variable "api_desired_count" { type = number; default = 2 }
variable "api_max_count" { type = number; default = 10 }
variable "tags" { type = map(string); default = {} }
