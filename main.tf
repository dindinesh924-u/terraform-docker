terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_image" "nginx" {
  name = "terraform-docker-demo:latest"

  build {
    context    = "."
    dockerfile = "Dockerfile"
  }
}

resource "docker_container" "web" {
  name  = "terraform-docker-container"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 9000
  }
}

