output "instance_id" {
  description = "The ID of the Logs instance (created, or the provided instance_id when create_instance is false)."
  value       = var.create_instance ? module.instance.instance_id : var.instance_id
}

output "ingest_url" {
  description = "URL to ingest logs. Null when create_instance is false."
  value       = module.instance.ingest_url
}

output "ingest_otlp_url" {
  description = "URL to ingest logs via OTLP. Null when create_instance is false."
  value       = module.instance.ingest_otlp_url
}

output "query_url" {
  description = "URL to query logs. Null when create_instance is false."
  value       = module.instance.query_url
}

output "query_range_url" {
  description = "URL to query logs over a time range. Null when create_instance is false."
  value       = module.instance.query_range_url
}

output "datasource_url" {
  description = "URL usable as a Grafana datasource. Null when create_instance is false."
  value       = module.instance.datasource_url
}

output "access_token_ids" {
  description = "Map of access token key to access token ID."
  value       = module.access_token.access_token_ids
}

output "access_tokens" {
  description = "Map of access token key to the generated token value. Sensitive."
  value       = module.access_token.access_tokens
  sensitive   = true
}

output "access_token_valid_until" {
  description = "Map of access token key to the date and time until which the token is valid."
  value       = module.access_token.valid_until
}
