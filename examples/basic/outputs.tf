output "instance_id" {
  description = "The ID of the Logs instance created by the example."
  value       = module.logs.instance_id
}

output "ingest_otlp_url" {
  description = "The OTLP ingest URL of the Logs instance."
  value       = module.logs.ingest_otlp_url
}

output "access_token_ids" {
  description = "The access token IDs created by the example."
  value       = module.logs.access_token_ids
}
