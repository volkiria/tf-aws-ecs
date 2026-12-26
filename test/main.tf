module "ecs_cluster" {
  source = "../"

  region                       = var.region
  cluster_name                 = var.cluster_name
  allowed_capacity_providers   = var.allowed_capacity_providers
  container_insights           = var.container_insights
  default_capacity_provider    = var.default_capacity_provider
  ecs_exec                     = local.ecs_exec
  ephemeral_storage_kms_key_id = var.ephemeral_storage_kms_key_id
  managed_storage_kms_key_id   = var.managed_storage_kms_key_id
  tags                         = var.tags
}

