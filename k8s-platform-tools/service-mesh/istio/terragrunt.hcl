include "common" {
  path = find_in_parent_folders("common.hcl")
}

terraform {
  source = "git::https://git@github.com/cloudon-one/k8s-platform-modules.git//k8s-platform-istio?ref=dev"
}

dependency "cert_manager" {
  config_path = "../../core-platform/cert-manager"
  mock_outputs = {
    namespace = "cert-manager"
  }
}

dependency "external_dns" {
  config_path = "../../core-platform/external-dns"
  mock_outputs = {
    namespace = "external-dns"
  }
}

locals {
  platform_vars = yamldecode(file(find_in_parent_folders("platform_vars.yaml")))
  tool          = basename(get_terragrunt_dir())
}

inputs = merge(
  local.platform_vars.Platform.Tools[local.tool].inputs,
  {
  }
)