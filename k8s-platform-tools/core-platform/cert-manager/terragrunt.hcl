include "common" {
  path = find_in_parent_folders("common.hcl")
}

terraform {
  source = "git::https://git@github.com/cloudon-one/k8s-platform-modules.git//k8s-platform-cert-manager?ref=dev"
}

locals {
  platform_vars = yamldecode(file(find_in_parent_folders("platform_vars.yaml")))
  tool          = basename(get_terragrunt_dir())
}

inputs = merge(
  local.platform_vars.Platform.Tools[local.tool].inputs,
  {
    aws_iam_oidc_provider_arn = "arn:aws:iam::${local.platform_vars.common.aws_account_id}:oidc-provider/${local.platform_vars.common.cluster_oidc_provider}"
    aws_iam_oidc_provider     = local.platform_vars.common.cluster_oidc_provider
    route53_hosted_zone_id    = local.platform_vars.common.route53_hosted_zone_id
    tags                      = local.platform_vars.common.common_tags
  }
)
