output "bucket_name" {
  value       = aws_s3_bucket.vault.id
  description = "Name of the evidence vault bucket."
}

output "bucket_arn" {
  value       = aws_s3_bucket.vault.arn
  description = "ARN of the evidence vault bucket."
}

output "lock_mode" {
  value       = var.lock_mode
  description = "Object Lock mode in effect (GOVERNANCE or COMPLIANCE)."
}
