
locals {
  # Consistent naming convention: project-environment-resource
  # name_prefix    = "${var.project_name}-${var.environment}"
  # lambda_name    = "${local.name_prefix}-handler"
  # log_group_name = "/aws/lambda/${local.lambda_name}"

  # Source code packaging
  source_dir_1    = "${path.module}/src/test_folder_1"
  zip_path_1  = "${path.module}/.terraform/payload_1.zip"
  source_dir_2    = "${path.module}/src/test_folder_2"
  zip_path_2  = "${path.module}/.terraform/payload_2.zip"
}