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

# --------------------------------------------------------------------------
# Reference data library
# --------------------------------------------------------------------------
# A second lake, held separately from the synthetic one. It holds observed,
# non-synthetic material that carries a different classification, so the roles
# allowed to read it are listed separately rather than inheriting the synthetic
# lake list. The default is no reader, so access is granted deliberately.

variable "reference_data_lake_reader_role_names" {
  description = "Team role names given read access to the reference data library. Listed separately from the synthetic lake because the reference corpus carries a different classification. Empty means no team role gets access."
  type        = list(string)
  default     = []
}

variable "reference_data_lake_bucket_arn" {
  description = "ARN of the reference data library bucket. Required when reference_data_lake_reader_role_names is set."
  type        = string
  default     = ""
}

variable "reference_data_lake_kms_key_arn" {
  description = "ARN of the reference data library encryption key. Reading an encrypted object needs kms:Decrypt as well as s3:GetObject."
  type        = string
  default     = ""
}

variable "reference_data_lake_dataset_prefix" {
  description = "Dataset prefix in the reference data library bucket."
  type        = string
  default     = "datasets/"
}

variable "reference_data_lake_metadata_prefix" {
  description = "Metadata prefix in the reference data library bucket."
  type        = string
  default     = "metadata/"
}
