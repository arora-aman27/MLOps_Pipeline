variable "aws_region" {
  default = "ap-south-1"
}

variable "cluster_name" {
  default = "mlops-eks-cluster_dev"
  type = string
}

variable "ecr_repo_name" {
  default = "mlops-model-repo_dev"
  type = string
}

variable "bucket_name" {
  default = "mlops-model-artifacts-bucket-dev"
  type = string
}