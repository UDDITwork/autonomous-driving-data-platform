################################################################################
# DynamoDB Tables for AD Platform
################################################################################

resource "aws_dynamodb_table" "datasets" {
  name         = "${var.project_name}-datasets"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "dataset_id"

  attribute {
    name = "dataset_id"
    type = "S"
  }

  attribute {
    name = "vehicle_id"
    type = "S"
  }

  global_secondary_index {
    name            = "vehicle-index"
    hash_key        = "vehicle_id"
    projection_type = "ALL"
  }

  point_in_time_recovery { enabled = true }

  server_side_encryption {
    enabled = true
  }

  tags = var.tags
}

resource "aws_dynamodb_table" "pipelines" {
  name         = "${var.project_name}-pipelines"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "pipeline_id"

  attribute {
    name = "pipeline_id"
    type = "S"
  }

  point_in_time_recovery { enabled = true }
  tags = var.tags
}

resource "aws_dynamodb_table" "vehicles" {
  name         = "${var.project_name}-vehicles"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "vehicle_id"

  attribute {
    name = "vehicle_id"
    type = "S"
  }

  point_in_time_recovery { enabled = true }
  tags = var.tags
}

output "datasets_table_name" { value = aws_dynamodb_table.datasets.name }
output "pipelines_table_name" { value = aws_dynamodb_table.pipelines.name }
output "vehicles_table_name" { value = aws_dynamodb_table.vehicles.name }
