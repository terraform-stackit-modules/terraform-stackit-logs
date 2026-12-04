output "instance_id" {
  description = "The ID of the Logs instance (null when create_instance is false)."
  value       = var.create_instance ? stackit_logs_instance.this[0].instance_id : null
}

output "ingest_url" {
  description = "URL to ingest logs (null when create_instance is false)."
  value       = var.create_instance ? stackit_logs_instance.this[0].ingest_url : null
}

output "ingest_otlp_url" {
  description = "URL to ingest logs via OTLP (null when create_instance is false)."
  value       = var.create_instance ? stackit_logs_instance.this[0].ingest_otlp_url : null
}

output "query_url" {
  description = "URL to query logs (null when create_instance is false)."
  value       = var.create_instance ? stackit_logs_instance.this[0].query_url : null
}

output "query_range_url" {
  description = "URL to query logs over a time range (null when create_instance is false)."
  value       = var.create_instance ? stackit_logs_instance.this[0].query_range_url : null
}

output "datasource_url" {
  description = "URL usable as a Grafana datasource (null when create_instance is false)."
  value       = var.create_instance ? stackit_logs_instance.this[0].datasource_url : null
}
