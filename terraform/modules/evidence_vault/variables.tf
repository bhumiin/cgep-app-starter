variable "bucket_name" {
  type        = string
  description = "Globally unique name for the evidence vault bucket."
}

variable "kms_key_arn" {
  type        = string
  description = "Customer-managed key used to encrypt evidence objects."
}

variable "retention_days" {
  type        = number
  description = "Default Object Lock retention applied to every uploaded object."
  default     = 30

  validation {
    condition     = var.retention_days >= 1 && var.retention_days <= 3650
    error_message = "retention_days must be between 1 and 3650."
  }
}

variable "lock_mode" {
  type        = string
  description = "GOVERNANCE allows a privileged bypass; COMPLIANCE cannot be bypassed by anyone, including root."
  default     = "GOVERNANCE"

  validation {
    condition     = contains(["GOVERNANCE", "COMPLIANCE"], var.lock_mode)
    error_message = "lock_mode must be GOVERNANCE or COMPLIANCE."
  }
}
