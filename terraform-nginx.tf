terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.0.0-beta2"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_image" "nginxdemo_image" {
  name = "nginxdemos/hello"
}

resource "docker_container" "nginxdemo_container" {
  name  = "nginxdemo_container"
  image = docker_image.nginxdemo_image.name

  ports {
    internal = 80
    external = 8000
  }
}