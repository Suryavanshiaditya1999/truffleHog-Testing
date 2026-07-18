terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"

  access_key = "DUMMYACCESSKEY1234567890"
  secret_key = "DUMMYSECRETKEYabcdefghijklmnopqrstuvwxyz1234567890"
}

resource "aws_vpc" "main_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "demo-vpc"
    Environment = "development"
    ManagedBy   = "Terraform"
  }
}
