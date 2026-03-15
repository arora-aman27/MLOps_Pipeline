module "eks" {
  source = "./modules/eks"

  cluster_name = var.cluster_name
}

module "ecr" {
  source = "./modules/ecr"

  ecr_repo_name = var.ecr_repo_name
}

module "s3" {
  source = "./modules/s3"

  bucket_name = var.bucket_name
}

module "sagemaker" {
  source = "./modules/sagemaker"
}