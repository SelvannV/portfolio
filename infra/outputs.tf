output "registry_endpoint" {
  description = "Scaleway Container Registry endpoint."
  value       = data.scaleway_registry_namespace.main.endpoint
}

output "container_namespace_id" {
  description = "ID of the Scaleway Serverless Container namespace."
  value       = scaleway_container_namespace.main.id
}

output "container_id" {
  description = "ID of the Scaleway Serverless Container."
  value       = scaleway_container.app.id
}

output "container_url" {
  description = "Public HTTPS endpoint of the deployed portfolio container."
  value       = scaleway_container.app.public_endpoint
}

output "custom_domain" {
  description = "Bound custom domain hostname, if configured."
  value       = var.custom_domain != "" ? scaleway_container_domain.custom[0].hostname : null
}
