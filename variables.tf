# ─── Core ─────────────────────────────────────────────────────────────────────

variable "project_id" {
  description = "STACKIT project ID to which the Logs instance and its access tokens are associated."
  type        = string
}

variable "region" {
  description = "The resource region. If not defined, the provider region is used."
  type        = string
  default     = null
}

# ─── Instance ─────────────────────────────────────────────────────────────────

variable "create_instance" {
  description = "Whether to create the Logs instance. Set to false to manage access tokens against an existing instance provided via `instance_id`."
  type        = bool
  default     = true
}

variable "instance_id" {
  description = "ID of an existing Logs instance. Used for access tokens when `create_instance` is false."
  type        = string
  default     = null
}

variable "display_name" {
  description = "The displayed name of the Logs instance. Required when `create_instance` is true."
  type        = string
  default     = null
}

variable "retention_days" {
  description = "The log retention time in days. Required when `create_instance` is true."
  type        = number
  default     = null
}

variable "description" {
  description = "The description of the Logs instance."
  type        = string
  default     = null
}

variable "acl" {
  description = "The access control list entries (CIDRs) for the Logs instance."
  type        = list(string)
  default     = null
}

# ─── Access tokens ────────────────────────────────────────────────────────────

variable "access_tokens" {
  description = <<-EOT
    Map of access tokens to create on the instance, keyed by a stable identifier. Each value:
      - `display_name`        : displayed name of the token (default: the map key).
      - `description`         : description of the token.
      - `permissions`         : list of permissions, `read` and/or `write` (required).
      - `lifetime`            : lifetime in days; if unset the token does not expire.
      - `rotate_when_changed` : map whose change forces a new token (rotation).
    The generated token values are exposed via the `access_tokens` output (sensitive).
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
