locals {
  managed_storage_config = var.ephemeral_storage_kms_key_id != null ? { enabled = { ephemeral_storage_kms_key_id = var.ephemeral_storage_kms_key_id, managed_storage_kms_key_id = var.managed_storage_kms_key_id } } : {}
  ecs_exec_config        = var.ecs_exec.enabled ? { enabled = var.ecs_exec } : {}
  ecs_settings_config    = { containerInsights = var.container_insights }
}