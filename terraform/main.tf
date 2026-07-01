provider "aws" {
  region = "ap-south-1" 
}

# 1. S3 Bucket for raw data
resource "aws_s3_bucket" "data_bucket" {
  bucket = "company-raw-data-bucket-xyz"
}

# 2. DynamoDB Table for processed data
resource "aws_dynamodb_table" "processed_data" {
  name           = "ProcessedDataTable"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "FileId"
  
  attribute {
    name = "FileId"
    type = "S"
  }
}

# 3. IAM Role for Lambda
resource "aws_iam_role" "lambda_exec_role" {
  name = "serverless_pipeline_lambda_role"
  assume_role_policy = jsonencode({
    # (Standard Lambda Assume Role Policy would go here)
  })
}

# 4. AWS Lambda Function (Python)
resource "aws_lambda_function" "data_processor" {
  function_name = "ProcessDataFunction"
  role          = aws_iam_role.lambda_exec_role.arn
  handler       = "app.lambda_handler"
  runtime       = "python3.9"
  # Points to the zip of your src directory
  filename      = "lambda_function.zip" 
}