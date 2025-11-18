# Настройка провайдера путь       /home/milena/terraform
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"  # Укажите ваш регион
}

# Создание S3 бакета
resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-terraform-bucket-12345"  # Уникальное имя бакета

  tags = {
    Name        = "My Terraform Bucket"
    Environment = "Dev"
  }
}

# Блокировка публичного доступа (рекомендуется)
resource "aws_s3_bucket_public_access_block" "my_bucket_pab" {
  bucket = aws_s3_bucket.my_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Включение версионирования (опционально)
resource "aws_s3_bucket_versioning" "my_bucket_versioning" {
  bucket = aws_s3_bucket.my_bucket.id
  
  versioning_configuration {
    status = "Enabled"
  }
}

# Вывод информации о созданном бакете
output "bucket_name" {
  value = aws_s3_bucket.my_bucket.id
}

output "bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn
}
