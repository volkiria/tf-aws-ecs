region             = "eu-west-1"
cluster_name       = "ecs-test-cluster"
container_insights = "disabled"
tags = {
  Purpose = "test"
}
ephemeral_storage_kms_key_id = "<existing_kms_key_arn>"
managed_storage_kms_key_id   = "<existing_kms_key_arn>"

ecs_exec = {
  enabled               = true,
  logging               = "OVERRIDE",
  kms_key_id            = "<existing_kms_key_arn>"
  enable_logging_s3     = true
  enable_logging_cwlogs = true
}
