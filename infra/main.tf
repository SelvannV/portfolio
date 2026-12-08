data "scaleway_registry_namespace" "main" {
  name = var.namespace
}

resource "scaleway_container_namespace" "main" {
  name        = var.namespace
  description = "Serverless container namespace for ${var.namespace}"
}

resource "scaleway_container" "app" {
  name               = var.project_name
  namespace_id       = scaleway_container_namespace.main.id
  image              = "${data.scaleway_registry_namespace.main.endpoint}/${var.image_name}:${var.image_tag}"
  port               = var.container_port
  cpu_limit          = var.cpu_limit
  memory_limit_bytes = var.memory_limit_mb * 1024 * 1024
  min_scale          = var.min_scale
  max_scale          = var.max_scale
  privacy            = "public"
  protocol           = "http1"
  sandbox            = "v2"

  https_connections_only = true

  environment_variables = {
    NODE_ENV                = "production"
    NEXT_TELEMETRY_DISABLED = "1"
    HOSTNAME                = "0.0.0.0"
  }

}

resource "scaleway_container_domain" "custom" {
  count = var.custom_domain != "" ? 1 : 0

  container_id = scaleway_container.app.id
  hostname     = var.custom_domain
}
