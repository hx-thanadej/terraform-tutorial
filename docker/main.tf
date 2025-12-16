# Specify the required Docker provider
terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 3.6"
    }
  }
}

# Configure the provider to connect to the Docker daemon
provider "docker" {
  host = "unix:///Users/harmonyx/.docker/run/docker.sock" # Default for local Linux/WSL2
}

# Pull the latest NGINX image
resource "docker_image" "nginx_image" {
  name = "nginx:1.29.4-alpine3.23-slim"
}

# Create and run an NGINX container
resource "docker_container" "nginx_container" {
  name  = "example_nginx"
  image = docker_image.nginx_image.image_id
  restart = "always"
  ports {
    internal = 80
    external = 5555
  }
}
