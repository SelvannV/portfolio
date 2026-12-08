variable "project_name" {
  type        = string
  description = "Base name used for Scaleway registry, container namespace, and container."
  default     = "portfolio"
}

variable "region" {
  type        = string
  description = "Scaleway region (e.g. fr-par, nl-ams, pl-waw)."
  default     = "fr-par"
}

variable "zone" {
  type        = string
  description = "Scaleway availability zone."
  default     = "fr-par-1"
}

variable "scaleway_project_id" {
  type        = string
  description = "Scaleway Project ID. Leave null to use SCW_DEFAULT_PROJECT_ID."
  default     = null
}

variable "registry_is_public" {
  type        = bool
  description = "Whether images in the Scaleway Container Registry namespace are publicly pullable."
  default     = false
}

variable "image_name" {
  type        = string
  description = "Docker image name inside the registry namespace (matches Dockerfile / CI workflow)."
  default     = "portfolio"
}

variable "image_tag" {
  type        = string
  description = "Docker image tag to deploy."
  default     = "latest"
}

variable "container_port" {
  type        = number
  description = "Listening port exposed by the Next.js container."
  default     = 3000
}

# Scaleway pairs vCPU and memory into fixed tiers:
#   70 mvCPU  -> 128 MB
#   140 mvCPU -> 256 MB
#   280 mvCPU -> 512 MB
#   560 mvCPU -> 1024 MB
variable "cpu_limit" {
  type        = number
  description = "Container vCPU limit in mvCPU (must match the Scaleway tier for memory_limit_mb)."
  default     = 140
}

variable "memory_limit_mb" {
  type        = number
  description = "Container memory limit in MB (must match the Scaleway tier for cpu_limit)."
  default     = 256
}

variable "min_scale" {
  type        = number
  description = "Minimum running container instances (0 enables scale-to-zero)."
  default     = 0
}

variable "max_scale" {
  type        = number
  description = "Maximum running container instances."
  default     = 2
}

variable "custom_domain" {
  type        = string
  description = "Optional custom hostname to bind to the container (e.g. portfolio.example.com)."
  default     = ""
}

variable "namespace" {
  type        = string
  description = "Container registry and container namespace"
}
