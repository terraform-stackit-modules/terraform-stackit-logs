resource "stackit_logs_access_token" "this" {
  for_each = var.access_tokens

  project_id          = var.project_id
  region              = var.region
  instance_id         = var.instance_id
  display_name        = coalesce(each.value.display_name, each.key)
  description         = each.value.description
  permissions         = each.value.permissions
  lifetime            = each.value.lifetime
  rotate_when_changed = each.value.rotate_when_changed

  lifecycle {
    precondition {
      condition     = var.instance_id != null
      error_message = "instance_id is required to create access tokens (set it when create_instance = false)."
    }
  }
}
