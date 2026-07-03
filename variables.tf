variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "environment" {
  type    = string
  default = "production"
}

variable "app_name" {
  type    = string
  default = "flask-app"
}

variable "container_port" {
  type    = number
  default = 80 # Public sample image listens on port 80
}
