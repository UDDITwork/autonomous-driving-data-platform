#!/bin/bash
# Initialize LocalStack with required AWS resources

echo "Initializing LocalStack resources..."

# S3 Buckets
awslocal s3 mb s3://ad-platform-raw-data
awslocal s3 mb s3://ad-platform-processed-data
awslocal s3 mb s3://ad-platform-ml-models

# DynamoDB Tables
awslocal dynamodb create-table \
    --table-name ad-platform-datasets \
    --attribute-definitions AttributeName=dataset_id,AttributeType=S \
    --key-schema AttributeName=dataset_id,KeyType=HASH \
    --billing-mode PAY_PER_REQUEST

awslocal dynamodb create-table \
    --table-name ad-platform-pipelines \
    --attribute-definitions AttributeName=pipeline_id,AttributeType=S \
    --key-schema AttributeName=pipeline_id,KeyType=HASH \
    --billing-mode PAY_PER_REQUEST

awslocal dynamodb create-table \
    --table-name ad-platform-vehicles \
    --attribute-definitions AttributeName=vehicle_id,AttributeType=S \
    --key-schema AttributeName=vehicle_id,KeyType=HASH \
    --billing-mode PAY_PER_REQUEST

# SQS Queues
awslocal sqs create-queue --queue-name ad-platform-ingestion.fifo --attributes FifoQueue=true
awslocal sqs create-queue --queue-name ad-platform-processing.fifo --attributes FifoQueue=true

echo "LocalStack initialization complete!"
