variable "project_id" {
  description = "STACKIT project ID to which the Logs instance is associated."
  type        = string
}

variable "create_instance" {
  description = "Whether to create the Logs instance."
  type        = bool
  default     = true
}

variable "region" {
  description = "The resource region. If not defined, the provider region is used."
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
