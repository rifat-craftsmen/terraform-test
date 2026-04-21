# Package all files of the source code folder into a zip single `file`
data "archive_file" "deployment_package_1" {
  type        = "zip"
  source_dir  = local.source_dir_1
  output_path = local.zip_path_1
}

# Lambda function
resource "aws_lambda_function" "test_lambda_1" {
  function_name = "trainee_rifat_test_lambda_1"
  description   = "Demo first Lambda deployed via Terraform"

  # Deployment package
  filename         = data.archive_file.deployment_package_1.output_path
  source_code_hash = data.archive_file.deployment_package_1.output_base64sha256

  # Runtime configuration
  runtime = "python3.9"
  handler = "testFile.testFunction"  # filename.function_name [it tells Lambda what to execute inside the zip]

  # Execution role
  role = aws_iam_role.test_exec_role.arn

  # Resource allocation
  memory_size = var.lambda_memory_mb
  timeout     = var.lambda_timeout_seconds

  # Environment variables
  environment {
    variables = {
      ENVIRONMENT = var.environment,
      TEST_VAR    = var.test_variable,
      TABLE_NAME  = aws_dynamodb_table.test_table.name
    }
  }

  depends_on = [
    aws_cloudwatch_log_group.cloudwatch_logs_1,
    aws_iam_role_policy_attachment.test_permissions,
    aws_iam_role_policy_attachment.dynamodb_permissions,  
    aws_dynamodb_table.test_table
  ]

}










# Each Lambda should have its own:
#   - Separate source_dir folder
#   - Separate output_path zip file
#   - Separate archive_file blocks
#   - Correct runtime and handler



# ----------- second lambda configuration ----------------


# Package the source code into a zip file
data "archive_file" "deployment_package_2" {
  type        = "zip"
  source_dir  = local.source_dir_2
  output_path = local.zip_path_2
}


resource "aws_lambda_function" "test_lambda_2" {
  function_name = "trainee_rifat_test_lambda_2"
  description   = "Demo second Lambda deployed via Terraform "

  # Deployment package
  filename         = data.archive_file.deployment_package_2.output_path
  source_code_hash = data.archive_file.deployment_package_2.output_base64sha256

  # Runtime configuration
  runtime = "nodejs18.x"
  handler = "testFile.testFunction"  # filename.function_name

  # Execution role
  role = aws_iam_role.test_exec_role.arn

  # Resource allocation
  memory_size = var.lambda_memory_mb
  timeout     = var.lambda_timeout_seconds

  # Environment variables
  environment {
    variables = {
      ENVIRONMENT = var.environment,
      TEST_VAR    = var.test_variable,
      TABLE_NAME  = aws_dynamodb_table.test_table.name
    }
  }

  depends_on = [
    aws_cloudwatch_log_group.cloudwatch_logs_1,
    aws_iam_role_policy_attachment.test_permissions,
    aws_iam_role_policy_attachment.dynamodb_permissions,  
    aws_dynamodb_table.test_table
  ]
}
