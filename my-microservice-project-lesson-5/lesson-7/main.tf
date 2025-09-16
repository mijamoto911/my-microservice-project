

# Підключаємо модуль S3 та DynamoDB
module "s3_backend" {
  source      = "./modules/s3-backend"
  bucket_name = "eduard-schumacher-tf-bucket"
  table_name  = "terraform-locks"
}

# Підключаємо модуль VPC
module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr_block     = "10.0.0.0/16"
  public_subnets     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets    = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]
  vpc_name           = "lesson-7-vpc"
}

module "ecr" {
  source             = "./modules/ecr"
  repository_name    = "lesson-7-django-app"
  image_scan_on_push = true
  tags = {
    Project     = "lesson-7"
    Environment = "dev"
  }
}


module "eks" {
  source = "./modules/eks"

  cluster_name    = "lesson-7-eks-cluster"
  cluster_version = "1.28"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = concat(module.vpc.private_subnets, module.vpc.public_subnets)

  node_group_name         = "lesson-7-nodes"
  node_group_capacity     = "t3.medium"
  node_group_min_size     = 2
  node_group_max_size     = 6
  node_group_desired_size = 2
}

module "jenkins" {
  source = "./modules/jenkins"

  cluster_name   = module.eks.cluster_name
  cluster_host   = module.eks.cluster_endpoint
  cluster_ca_b64 = module.eks.cluster_certificate_authority_data

  namespace      = "jenkins"
  chart_version  = "5.2.0"
  jenkins_values = file("${path.module}/modules/jenkins/values.yaml")

  providers = {
    kubernetes = kubernetes.eks
    helm       = helm.eks
  }
}

module "argo_cd" {
  source = "./modules/argo_cd"

  cluster_name   = module.eks.cluster_name
  cluster_host   = module.eks.cluster_endpoint
  cluster_ca_b64 = module.eks.cluster_certificate_authority_data

  namespace     = "argocd"
  chart_version = "6.7.12"
  argocd_values = file("${path.module}/modules/argo_cd/values.yaml")

  apps = [{
    name            = "django"
    namespace       = "default"
    repo_url        = "https://github.com/mijamoto911/my-microservice-project"
    target_revision = "main"
    path            = "charts/django-app"
  }]

  providers = {
    kubernetes = kubernetes.eks
    helm       = helm.eks
  }
}
