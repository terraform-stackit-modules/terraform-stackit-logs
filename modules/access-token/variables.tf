variable "project_id" {
  description = "STACKIT project ID to which the Logs instance is associated."
  type        = string
}

variable "instance_id" {
  description = "ID of the Logs instance the access tokens belong to."
  type        = string
  default     = null
}

variable "region" {
  description = "The resource region. If not defined, the provider region is used."
  type        = string
  default     = null
}

variable "access_tokens" {
  description = <<-EOT
    Map of access tokens to create on the instance, keyed by a stable identifier. Each value:
      - `display_name`        : displayed name of the token (default: the map key).
      - `description`         : description of the token.
      - `permissions`         : list of permissions, `read` and/or `write` (required).
      - `lifetime`            : lifetime in days; if unset the token does not expire.
      - `rotate_when_changed` : map whose change forces a new token (rotation).
    The generated token values are exposed via a sensitive output.
  EOT
  type = map(object({
    display_name        = optional(string)
    description         = optional(string)
    permissions         = list(string)
    lifetime            = optional(number)
    rotate_when_changed = optional(map(string))
  }))
  default = {}

  validation {
    condition = alltrue([
      for t in values(var.access_tokens) :
      length(t.permissions) > 0 && alltrue([for p in t.permissions : contains(["read", "write"], p)])
    ])
    error_message = "access_tokens[*].permissions must be a non-empty list containing only \"read\" and/or \"write\"."
  }

  validation {
    condition     = alltrue([for t in values(var.access_tokens) : t.lifetime == null ? true : t.lifetime >= 1])
    error_message = "access_tokens[*].lifetime must be at least 1 day when set."
  }
}
