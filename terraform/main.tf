
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "week3-terraform-nginx"
}

variable "image_name" {
  description = "Docker image to deploy"
  type        = string
  default     = "nginx:alpine"
}

variable "external_port" {
  description = "Host port for accessing Nginx"
  type        = number
  default     = 8083
}

resource "docker_image" "nginx" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.external_port
  }
}

output "container_name" {
  value = docker_container.nginx.name
}

output "application_url" {
  value = "http://localhost:${var.external_port}"
}
