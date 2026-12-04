#####################################################################################
# Terraform module examples are meant to show an _example_ on how to use a module
# per use-case. The code below should not be copied directly but referenced in order
# to build your own root module that invokes this module.
#
# This example is self-contained and requires only `project_id`: it creates a
# Logs instance and two access tokens (one read-only, one write-only with a lifetime).
#####################################################################################

module "logs" {
  source = "../.."

  project_id     = var.project_id
  display_name   = "example-logs"
  retention_days = 30

  access_tokens = {
    reader = {
      description = "Read-only token, e.g. for Grafana"
      permissions = ["read"]
    }
    writer = {
      description = "Write-only token for log shippers"
      permissions = ["write"]
      lifetime    = 30
    }
  }
}
