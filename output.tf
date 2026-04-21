output "lambda_1_function_name" {
  description = "Name of the first Lambda function"
  value       = aws_lambda_function.test_lambda_1.function_name
}

output "lambda_1_function_arn" {
  description = "ARN of the first Lambda function"
  value       = aws_lambda_function.test_lambda_1.arn
}

output "lambda_1_invoke_arn" {
  description = "Invoke ARN of the first Lambda (used for API Gateway integration)"
  value       = aws_lambda_function.test_lambda_1.invoke_arn
}

output "lambda_1_log_group_name" {
  description = "CloudWatch log group name for first Lambda"
  value       = aws_cloudwatch_log_group.cloudwatch_logs_1.name
}

output "lambda_2_function_name" {
  description = "Name of the second Lambda function"
  value       = aws_lambda_function.test_lambda_2.function_name
}

output "lambda_2_function_arn" {
  description = "ARN of the second Lambda function"
  value       = aws_lambda_function.test_lambda_2.arn
}

output "lambda_2_invoke_arn" {
  description = "Invoke ARN of the second Lambda (used for API Gateway integration)"
  value       = aws_lambda_function.test_lambda_2.invoke_arn
}

output "lambda_2_log_group_name" {
  description = "CloudWatch log group name for second Lambda"
  value       = aws_cloudwatch_log_group.cloudwatch_logs_2.name
}
