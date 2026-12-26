variable "region" {
  description = "The AWS region"
  type        = string
  nullable    = true
  default     = null
}

variable "cluster_name" {
  type        = string
  description = "The name of the ECS cluster"
}

variable "container_insights" {
  type        = string
  description = "ECS cluster Container Instance feature configuration"
  default     = "disabled"
}

variable "allowed_capacity_providers" {
  type    = list(string)
  default = ["FARGATE_SPOT"]
}

variable "default_capacity_provider" {
  type    = string
  default = "FARGATE_SPOT"
}

variable "ecs_exec" {
  type = object({
    enabled               = optional(bool, false)
    logging               = optional(string, "DEFAULT")
    kms_key_id            = optional(string, null)
    enable_logging_s3     = optional(bool, false),
    enable_logging_cwlogs = optional(bool, false),
  })
  default = {
    enabled               = false,
    logging               = "DEFAULT",
    kms_key_id            = null,
    enable_logging_s3     = false,
    enable_logging_cwlogs = false,
  }

  validation {
    condition     = var.ecs_exec.logging != "OVERRIDE" || var.ecs_exec.kms_key_id != null
    error_message = "CONFIG_ERROR: With logging type defined as 'OVERRIDE' The KMS key ID should be provided to encrypt logs"
  }
}
variable "ephemeral_storage_kms_key_id" {
  description = "KMS Key to be used for Fargate Ephemeral Storage encryption"
  type        = string
  nullable    = true
  default     = null
}

variable "managed_storage_kms_key_id" {
  description = "KMS Key to be used for Managed Storage encryption"
  type        = string
  nullable    = true
  default     = null
}

variable "tags" {
  description = "The map of tags to be assigned to resources"
  type        = map(string)
  default     = {}
}
