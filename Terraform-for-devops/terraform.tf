terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "bijaya-state-bucket"
    key          = "terraform.tfstate"
    region       = "ap-northeast-2"
    use_lockfile = true
  }
}
