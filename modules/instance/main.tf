resource "stackit_logs_instance" "this" {
  count = var.create_instance ? 1 : 0

  project_id     = var.project_id
  region         = var.region
  display_name   = var.display_name
  retention_days = var.retention_days
  description    = var.description
  acl            = var.acl

  lifecycle {
    precondition {
      condition     = var.display_name != null && var.retention_days != null
      error_message = "display_name and retention_days are required when create_instance = true."
    }
  }
}
