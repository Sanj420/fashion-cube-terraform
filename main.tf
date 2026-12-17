
data "aws_caller_identity" "current" {}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "iam_user_arn" {
  value = data.aws_caller_identity.current.arn
}
