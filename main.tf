terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# data "aws_ami" "ubuntu" { ... }
# resource "aws_instance" "web_server" { ... }

resource "aws_db_instance" "mysql_db" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  db_name              = "assign3db"
  username             = "admin"
  password             = "ChangeMe12345!"
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true
  publicly_accessible  = false
}

resource "aws_s3_bucket" "assignment_bucket" {
  bucket = "devops-assign3-waseem-052-2026"

  tags = {
    Name = "devops-assign3-s3"
  }
}