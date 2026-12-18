# environments/reference-data-lake/outputs.tf

output "bucket_name" {
  description = "Name of the reference data library bucket. Pass this to upload scripts as REFERENCE_DATA_BUCKET."
  value       = module.reference_data_lake.bucket_name
}

output "bucket_arn" {
  description = "ARN of the reference data library bucket."
  value       = module.reference_data_lake.bucket_arn
}

output "kms_key_arn" {
  description = "ARN of the reference data library encryption key."
  value       = module.reference_data_lake.kms_key_arn
}

output "dataset_prefix" {
  description = "Prefix for dataset files."
  value       = module.reference_data_lake.dataset_prefix
}

output "metadata_prefix" {
  description = "Prefix for metadata files."
  value       = module.reference_data_lake.metadata_prefix
}

output "audit_log_group" {
  description = "Name of the object-level audit log group."
  value       = module.reference_data_lake.audit_log_group
}

output "lakeformation_register_role_arn" {
  description = "ARN of the Lake Formation registration role, whether self-created or supplied externally."
  value       = module.reference_data_lake.lakeformation_register_role_arn
}
