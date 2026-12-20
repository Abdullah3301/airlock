variable "aws_region" {
  description = "Region for everything in this project."
  type        = string
  default     = "us-east-1"
}

variable "github_owner" {
  description = "GitHub username that owns the repo."
  type        = string
}

variable "github_owner_id" {
  description = "Numeric GitHub user ID: gh api users/<you> --jq .id"
  type        = string
}

variable "github_repo" {
  description = "Repository name."
  type        = string
  default     = "airlock"
}

variable "github_repo_id" {
  description = "Numeric repository ID: gh api repos/<you>/airlock --jq .id"
  type        = string
}

variable "create_oidc_provider" {
  description = "Set to false if this AWS account already has the GitHub OIDC provider (for example from TC1)."
  type        = bool
  default     = true
}