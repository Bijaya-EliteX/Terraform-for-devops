locals {
    region = "ap-northeast-2"
    name = "bj-eks-cluster"
    vpc_cidr = "10.0.0.0/16"
    azs = ["ap-northeast-2a", "ap-northeast-2b"] //must be from same region, availability zones
    private_subnets= ["10.0.1.0/24", "10.0.2.0/24"]
    public_subnets= ["10.0.101.0/24", "10.0.102.0/24"]
    intra_subnets=["10.0.5.0/24","10.0.6.0/24"]
    env= "dev"
}