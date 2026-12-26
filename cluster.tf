resource "aws_ecs_cluster" "this" {
  name = var.cluster_name

  dynamic "setting" {
    for_each = local.ecs_settings_config
    content {
      name  = setting.key
      value = setting.value
    }
  }

  configuration {
    dynamic "managed_storage_configuration" {
      for_each = local.managed_storage_config
      content {
        kms_key_id                           = managed_storage_configuration.value.managed_storage_kms_key_id
        fargate_ephemeral_storage_kms_key_id = managed_storage_configuration.value.ephemeral_storage_kms_key_id
      }
    }

    dynamic "execute_command_configuration" {
      for_each = local.ecs_exec_config
      content {
        kms_key_id = execute_command_configuration.value.kms_key_id
        logging    = execute_command_configuration.value.logging

        dynamic "log_configuration" {
          for_each = execute_command_configuration.value.logging == "OVERRIDE" ? { enabled = true } : {}
          content {
            cloud_watch_encryption_enabled = execute_command_configuration.value.cloud_watch_log_group_name != null ? true : null
            cloud_watch_log_group_name     = execute_command_configuration.value.cloud_watch_log_group_name
            s3_bucket_encryption_enabled   = execute_command_configuration.value.s3_buket_name != null ? true : null
            s3_bucket_name                 = execute_command_configuration.value.s3_buket_name
            s3_key_prefix                  = execute_command_configuration.value.s3_buket_name != null ? execute_command_configuration.value.s3_key_prefix : null
          }
        }
      }
    }
  }

  tags = merge(var.tags, {
    Name = var.cluster_name
  })
}

resource "aws_ecs_cluster_capacity_providers" "this" {
  cluster_name = aws_ecs_cluster.this.name

  capacity_providers = var.allowed_capacity_providers

  default_capacity_provider_strategy {
    base              = 1
    weight            = 100
    capacity_provider = var.default_capacity_provider
  }
}