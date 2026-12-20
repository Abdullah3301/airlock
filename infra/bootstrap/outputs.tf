# Marked sensitive so they never print by accident (role ARNs hold the account ID).
# Read one with: terraform output -raw <name>

output "state_bucket" {
  description = "Repo variable TF_STATE_BUCKET"
  value       = aws_s3_bucket.state.bucket
}

output "plan_role_arn" {
  value     = aws_iam_role.plan.arn
  sensitive = true
}

output "deploy_role_arn" {
  value     = aws_iam_role.deploy.arn
  sensitive = true
}

output "ecr_repository_url" {
  value     = aws_ecr_repository.app.repository_url
  sensitive = true
}