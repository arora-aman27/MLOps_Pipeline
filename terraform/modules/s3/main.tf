resource "aws_s3_bucket" "mlops_bucket" {
  bucket = var.bucket_name

  tags = {
    Name = "mlops-artifacts"
  }
}