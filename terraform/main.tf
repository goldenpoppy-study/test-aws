terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-1"
}

resource "aws_instance" "app_server" {
    ami = "ami-0e1263079791a10fc"
    instance_type = "t3.micro"

    tags = {
    Name        = "test aws-server"
    ManagedBy   = "GenAI-IDP-Terraform"
    }
  
}