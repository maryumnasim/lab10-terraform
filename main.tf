terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  shared_config_files      = ["~/.aws/config"]
  shared_credentials_files = ["~/.aws/credentials"]
}

resource "aws_vpc" "development_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "development-vpc"
  }
}

resource "aws_subnet" "dev_subnet_1" {
  vpc_id            = aws_vpc.development_vpc.id
  cidr_block        = "10.0.10.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "development-subnet-1"
  }
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_subnet" "default_subnet" {
  vpc_id            = data.aws_vpc.default.id
  cidr_block        = "172.31.48.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "default-subnet"
  }
}

output "vpc_id" {
  value = aws_vpc.development_vpc.id
}

output "vpc_arn" {
  value = aws_vpc.development_vpc.arn
}

output "vpc_cidr_block" {
  value = aws_vpc.development_vpc.cidr_block
}

output "vpc_region" {
  value = aws_vpc.development_vpc.region
}

output "vpc_name" {
  value = aws_vpc.development_vpc.tags["Name"]
}

output "vpc_tags_all" {
  value = aws_vpc.development_vpc.tags_all
}

output "subnet_id" {
  value = aws_subnet.dev_subnet_1.id
}

output "subnet_arn" {
  value = aws_subnet.dev_subnet_1.arn
}

output "subnet_cidr_block" {
  value = aws_subnet.dev_subnet_1.cidr_block
}

output "subnet_availability_zone" {
  value = aws_subnet.dev_subnet_1.availability_zone
}

output "subnet_name" {
  value = aws_subnet.dev_subnet_1.tags["Name"]
}

output "subnet_tags_all" {
  value = aws_subnet.dev_subnet_1.tags_all
}
