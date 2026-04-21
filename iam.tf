# Trust policy / Assume Role
data "aws_iam_policy_document" "test_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

# Execution role
resource "aws_iam_role" "test_exec_role" {
  name               = "test-exec-role"
  assume_role_policy = data.aws_iam_policy_document.test_assume_role.json
}

# Attach policy/permissions to the execution role
resource "aws_iam_role_policy_attachment" "test_permissions" {
  role       = aws_iam_role.test_exec_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Attach another policy for dynamoDB with the same role
resource "aws_iam_role_policy_attachment" "dynamodb_permissions" {
  role       = aws_iam_role.test_exec_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess"
}




# role has some policy/permissions on some resources and role attach a trust policy which defines who can use this role - thus use the permitted resources.
# trust policy can include multiple services - these services can use the role that has attached this trust policy in it
# multiple roles can attach same trust policy

# Lambda runs
#     → requests to assume the role
#     → AWS checks this trust policy
#     → policy says "lambda.amazonaws.com is allowed"
#     → Lambda gets the permissions attached to that role
#     → Lambda can now write to CloudWatch, access S3, etc.
