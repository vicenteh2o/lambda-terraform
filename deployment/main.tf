# trust policy
data "aws_iam_policy_document" "assume_role" {
    statement {
        effect = "Allow"

        principals {
            type        = "Service"
            identifiers = ["lambda.amazonaws.com"]
        }

        actions = ["sts:AssumeRole"]
    }
}
# rol iam_for_lambda to assign policy
resource "aws_iam_role" "iam_for_lambda" {
    name               = "iam_for_lambda"
    assume_role_policy = data.aws_iam_policy_document.assume_role.json
}
# Packages lambda.py into a .zip
data "archive_file" "lambda" {
    type        = "zip"
    source_file  = "${path.module}/../src/lambda.py"
    output_path = "lambda_function_src.zip"
}

resource "aws_lambda_function" "lambda" {
    filename = "lambda_function_src.zip"
    function_name = "py_tf_lambda"
    role = aws_iam_role.iam_for_lambda.arn

    source_code_hash = data.archive_file.lambda.output_base64sha256

    runtime = "python3.11"
    handler = "lambda.lambda_handler"
}