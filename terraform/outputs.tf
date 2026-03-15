output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "ecr_repository_url" {
  value = module.ecr.repository_url
}

output "s3_bucket_name" {
  value = module.s3.bucket_name
}

output "sagemaker_role_arn" {
  value = module.sagemaker.role_arn
}