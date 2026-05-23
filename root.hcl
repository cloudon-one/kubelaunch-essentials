terraform {
  extra_arguments "common" {
    commands = get_terraform_commands_that_need_vars()
  }
  extra_arguments "non-interactive" {
    commands  = ["apply"]
    arguments = ["-compact-warnings"]
  }
}

locals {
  platform_vars    = yamldecode(file("${get_repo_root()}/k8s-platform-tools/platform_vars.yaml"))
  eks_cluster_name = local.platform_vars.common.eks_cluster_name
  environment      = get_env("ENV", "dev")
  aws_region       = local.platform_vars.common.aws_region
  tags             = local.platform_vars.common.common_tags
}

remote_state {
  backend = "s3"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = {
    bucket         = "${local.platform_vars.common.owner}-${local.platform_vars.common.provider}-admin-${local.platform_vars.common.statebucketsuffix}"
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = local.platform_vars.common.aws_region
    encrypt        = true
    dynamodb_table = "${local.platform_vars.common.owner}-terraform-state-locks"
    kms_key_id     = "alias/terraform-state"

    skip_credentials_validation = false
    skip_metadata_api_check     = false
  }
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "aws" {
  region = "${local.platform_vars.common.aws_region}"

  default_tags {
    tags = ${jsonencode(local.tags)}
  }
}
EOF
}

generate "versions" {
  path      = "versions.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_version = ">= 1.12.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.1"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}
EOF
}
