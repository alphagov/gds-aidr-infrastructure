# environments/reference-data-lake/main.tf
#
# Stands up the reference data library in the Production account. Reference
# data is observed, non-synthetic material that synthetic output is measured
# against. It is held apart from the synthetic lake because it carries a
# different classification, retention period and audit trail.
#
# This environment has its own state key, so applying it cannot affect the
# synthetic lake in the data-lake environment.

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # STATE BUCKET
  backend "s3" {
    bucket       = "gds-aidr-terraform-state-production"
    key          = "reference-data-lake/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}

# --------------------------------------------------------------------------
# Provider: Production
# --------------------------------------------------------------------------
# The reference library lives in the Production account, alongside the
# synthetic lake but in its own bucket with its own key.

provider "aws" {
  region = "eu-west-2"

  default_tags {
    tags = {
      ManagedBy   = "terraform"
      Team        = "gds-aidr"
      Environment = "production"
      Repository  = "alphagov/gds-aidr-infrastructure"
    }
  }
}

# --------------------------------------------------------------------------
# Module: reference data library
# --------------------------------------------------------------------------
# writer_role_arns is deliberately empty. No workload role writes here. Upload
# is performed by an administrator from inside the Production account, which
# matches the rule that Production is reachable by administrators only.
#
# role_prefix differs from the synthetic lake. The module creates a Lake
# Formation registration role named "<role_prefix>-lakeformation-register",
# and both lakes are in the same account, so a shared prefix would collide.
#
# owner has no default. The Owner tag records the role accountable for the
# library, which is a decision to be made rather than inherited, and the value
# is supplied through terraform.tfvars so it stays out of the repository.

module "reference_data_lake" {
  source = "../../modules/data-lake"

  bucket_name           = var.bucket_name
  production_account_id = var.production_account_id
  dataset_prefix        = var.dataset_prefix
  metadata_prefix       = var.metadata_prefix
  role_prefix           = var.role_prefix

  reader_account_arns = var.reader_account_arns
  writer_role_arns    = var.writer_role_arns

  create_lakeformation_register_role = var.create_lakeformation_register_role
  lakeformation_register_role_arn    = var.lakeformation_register_role_arn

  audit_log_retention_days = var.audit_log_retention_days
  kms_key_description      = "Encryption key for the reference data library."

  tags = {
    Environment     = "production"
    AccountId       = var.production_account_id
    DataSensitivity = "reference-observed"
    Owner           = var.owner
  }
}
