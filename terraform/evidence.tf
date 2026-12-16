module "evidence_vault" {
  source = "./modules/evidence_vault"

  bucket_name    = "${local.name_prefix}-evidence-${local.suffix}"
  kms_key_arn    = aws_kms_key.data.arn
  retention_days = 30
  lock_mode      = "GOVERNANCE"

  # The root module's locals are visible to module arguments here.
}

