output "access_token_ids" {
  description = "Map of access token key to access token ID."
  value       = { for k, t in stackit_logs_access_token.this : k => t.access_token_id }
}

output "access_tokens" {
  description = "Map of access token key to the generated token value. Sensitive."
  value       = { for k, t in stackit_logs_access_token.this : k => t.access_token }
  sensitive   = true
}

output "valid_until" {
  description = "Map of access token key to the date and time until which the token is valid."
  value       = { for k, t in stackit_logs_access_token.this : k => t.valid_until }
}
