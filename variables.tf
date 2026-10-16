variable "name" {
  description = "Name of the ECR repository."
  type        = string
}

variable "image_tag_mutability" {
  description = "The tag mutability setting for the repository. IMMUTABLE prevents tags from being overwritten."
  type        = string
  default     = "IMMUTABLE"

  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE"], var.image_tag_mutability)
    error_message = "image_tag_mutability must be MUTABLE or IMMUTABLE."
  }
}

variable "scan_on_push" {
  description = "Whether images are scanned for vulnerabilities after being pushed."
  type        = bool
  default     = true
}

variable "encryption_type" {
  description = "The encryption type for the repository: KMS (default) or AES256."
  type        = string
  default     = "KMS"

  validation {
    condition     = contains(["AES256", "KMS"], var.encryption_type)
    error_message = "encryption_type must be AES256 or KMS."
  }
}

variable "kms_key" {
  description = "The ARN of a customer managed KMS key. Only valid when encryption_type is KMS. If null, the AWS managed key (aws/ecr) is used."
  type        = string
  default     = null

  validation {
    condition     = var.kms_key == null || var.encryption_type == "KMS"
    error_message = "kms_key can only be set when encryption_type is KMS."
  }
}

variable "policy" {
  description = "The JSON repository policy to apply to the repository."
  type        = string
  default     = null
}

variable "lifecycle_policy" {
  description = "The JSON lifecycle policy to apply to the repository."
  type        = string
  default     = null
}

variable "tags" {
  description = "A map of tags to assign to the repository."
  type        = map(string)
  default     = {}
}
