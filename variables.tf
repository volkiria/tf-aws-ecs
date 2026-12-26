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

  validation {
    condition     = contains(["enabled", "disabled", "enhanced"], var.container_insights)
    error_message = "CONFIG_ERROR: Valid values for container_insights are (enabled, disabled, enhanced)."
  }
}

variable "allowed_capacity_providers" {
  type    = list(string)
  default = ["FARGATE_SPOT"]

  validation {
    condition = alltrue(
      [for provider in var.allowed_capacity_providers : contains(["FARGATE_SPOT", "FARGATE"], provider)]
    )
    error_message = "CONFIG_ERROR: Valid values for each particular allowed_capacity_provider are (FARGATE_SPOT, FARGATE)."
  }
}

variable "default_capacity_provider" {
  type    = string
  default = "FARGATE_SPOT"

  validation {
    condition = contains(["FARGATE_SPOT", "FARGATE"], var.default_capacity_provider)

    error_message = "CONFIG_ERROR: Valid values for default_capacity_provider (FARGATE_SPOT, FARGATE)."
  }

  validation {
    condition = contains(var.allowed_capacity_providers, var.default_capacity_provider)

    error_message = "CONFIG_ERROR: Default capacity provider should be one of allowed"
  }
}

variable "ecs_exec" {
  type = object({
    enabled                    = optional(bool, false)
    logging                    = optional(string, "DEFAULT")
    kms_key_id                 = optional(string, null)
    s3_buket_name              = optional(string, null)
    s3_key_prefix              = optional(string, null)
    cloud_watch_log_group_name = optional(string, null)
  })

  validation {
    condition     = var.ecs_exec.logging != "OVERRIDE" || var.ecs_exec.s3_buket_name != null || var.ecs_exec.cloud_watch_log_group_name != null
    error_message = "CONFIG_ERROR: With logging type defined as 'OVERRIDE' either S3 or CW Logs should be configured."
  }

  validation {
    condition     = contains(["OVERRIDE", "NONE", "DEFAULT"], var.ecs_exec.logging)
    error_message = "CONFIG_ERROR: Valid values for ecs_exec.logging are (OVERRIDE, NONE, DEFAULT)."
  }

  validation {
    condition     = var.ecs_exec.logging != "OVERRIDE" || var.ecs_exec.kms_key_id != null
    error_message = "CONFIG_ERROR: With logging type defined as 'OVERRIDE' the KMS key ID shoudl be provided."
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

