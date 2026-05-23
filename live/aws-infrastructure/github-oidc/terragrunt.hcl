include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "${get_repo_root()}/modules/aws/github-oidc"
}

locals {
  platform_vars      = yamldecode(file("${get_repo_root()}/k8s-platform-tools/platform_vars.yaml"))
  state_bucket_name  = "${local.platform_vars.common.owner}-${local.platform_vars.common.provider}-admin-${local.platform_vars.common.statebucketsuffix}"
  lock_table_name    = "${local.platform_vars.common.owner}-terraform-state-locks"
  state_bucket_arn   = "arn:aws:s3:::${local.state_bucket_name}"
  lock_table_arn     = "arn:aws:dynamodb:${local.platform_vars.common.aws_region}:${local.platform_vars.common.aws_account_id}:table/${local.lock_table_name}"
}

inputs = {
  github_org = "cloudon-one"
  allowed_repositories = [
    "kubelaunch-essentials",
    "k8s-platform-modules"
  ]
  state_bucket_arns  = [local.state_bucket_arn]
  dynamodb_table_arn = local.lock_table_arn
  tags               = local.platform_vars.common.common_tags
}
