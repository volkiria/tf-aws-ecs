resource "aws_s3_bucket" "ecs_exec_logs" {
  count  = var.ecs_exec.enable_logging_s3 && var.ecs_exec.logging == "OVERRIDE" ? 1 : 0
  bucket = "${var.cluster_name}-exec-logs-${var.region}"

  tags = merge(var.tags, {
    Name = "${var.cluster_name}-exec-logs-${var.region}"
  })
}

resource "aws_cloudwatch_log_group" "ecs_exec_logs" {
  count = var.ecs_exec.enable_logging_cwlogs && var.ecs_exec.logging == "OVERRIDE" ? 1 : 0

  name              = "${var.cluster_name}-exec-logs-${var.region}"
  log_group_class   = "STANDARD"
  retention_in_days = 1
  kms_key_id        = var.ecs_exec.kms_key_id

  tags = merge(var.tags, {
    Name = "${var.cluster_name}-exec-logs-${var.region}"
  })
}
