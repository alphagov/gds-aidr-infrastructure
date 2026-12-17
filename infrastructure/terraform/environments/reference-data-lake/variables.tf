# environments/reference-data-lake/variables.tf

variable "production_account_id" {
  description = "AWS account ID for the Production account, where the reference library lives."
  type        = string
}

variable "bucket_name" {
  description = "Name of the reference data library bucket."
  type        = string
  default     = "gds-aidr-reference-data-library"
}

variable "dataset_prefix" {
  description = "Prefix for dataset files. Generic, so one bucket policy covers every domain and source."
  type        = string
  default     = "datasets/"
}

variable "metadata_prefix" {
  description = "Prefix for metadata files. Generic, so one bucket policy covers every domain and source."
  type        = string
  default     = "metadata/"
}

variable "reader_account_arns" {
  description = "Account root ARNs permitted to read the library cross-account. Development and Staging roots for internal use."
  type        = list(string)
  default     = []
}

variable "writer_role_arns" {
  description = "Role ARNs permitted to write into the library cross-account. Empty by design: upload is performed by an administrator from inside Production."
  type        = list(string)
  default     = []
}

variable "lakeformation_register_role_arn" {
  description = "ARN of an existing role Lake Formation uses to access the registered metadata location. Only used when create_lakeformation_register_role is false."
  type        = string
  default     = null
}

variable "create_lakeformation_register_role" {
  description = "Whether the data-lake module creates the Lake Formation registration role itself."
  type        = bool
  default     = true
}

variable "role_prefix" {
  description = "Prefix for IAM role names created by this environment. Must differ from the synthetic lake prefix, because both lakes are in the same account."
  type        = string
  default     = "gds-aidr-reference"
}

variable "audit_log_retention_days" {
  description = "How long object-level audit logs are retained."
  type        = number
  default     = 365
}

variable "owner" {
  description = "Role accountable for the reference data library, recorded as the Owner tag on the bucket, the KMS key, the audit log group and the Lake Formation registration role. No default: the accountable role is a deliberate decision and is supplied through terraform.tfvars, which is gitignored."
  type        = string

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must name an accountable role."
  }
}
