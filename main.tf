terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_network" "lab_net" {
  name = "vvce_iac_network"
}

resource "docker_container" "web_server" {
  image = docker_image.nginx.image_id
  name  = "vvce-web-server"

  ports {
    internal = 80
    external = 8083
  }

  networks_advanced {
    name = docker_network.lab_net.name
  }
}
