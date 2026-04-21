resource "aws_cloudwatch_log_group" "cloudwatch_logs_1" {
  name              = "/aws/lambda/trainee_rifat_test_lambda_1"
  retention_in_days = var.log_retention_days
}


resource "aws_cloudwatch_log_group" "cloudwatch_logs_2" {
  name              = "/aws/lambda/trainee_rifat_test_lambda_2"
  retention_in_days = var.log_retention_days
}
