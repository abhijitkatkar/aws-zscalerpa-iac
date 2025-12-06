terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
  required_version = ">= 1.0.0"
}

provider "aws" {
  alias   = "security"
  profile = "Security"
  region  = "us-east-1"
}

provider "aws" {
  alias   = "dev"
  profile = "Dev"
  region  = "us-east-1"
}

provider "aws" {
  alias   = "prod"
  profile = "Prod"
  region  = "us-east-1"
}
resource "random_id" "security" {
  byte_length = 4
}

resource "random_id" "dev" {
  byte_length = 4
}

resource "random_id" "prod" {
  byte_length = 4
}
