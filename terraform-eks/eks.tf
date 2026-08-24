module "eks" {
#importing the module template
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"


  #cluster info
  name               = local.name
  kubernetes_version = "1.33"

  # Optional
  endpoint_public_access = true

  # Optional: Adds the current caller identity as an administrator via cluster access entry
  enable_cluster_creator_admin_permissions = true

  compute_config = {
    enabled    = true
    node_pools = ["general-purpose"]
  }
  
  vpc_id     = module.vpc.vpc_id
  subnet_ids  = module.vpc.private_subnets
  addons = {
        vpc-cni = { //cluster network interface 
            most-recent = true
        }
        kube-proxy = {
            most-recent = true
        }
        core-dns = {
            most-recent =true
        }
    }

  #control plane network
  control_plane_subnet_ids = module.vpc.intra_subnets 

 
  #managing the nodes in the cluster, all deprecated now
  # eks_managed_node_group_defaults = {
   # instance_types = ["t2.medium"]
   # attach_cluster_primary_security_group = true
  #}

  eks_managed_node_groups ={
    bj-cluster-ng = {
        instance_types = ["t2.medium"]

        min_size = 2
        max_size = 3
        desired_size = 2 
        
        //Uses AWS Spot Instances (spare AWS capacity discounted up to 90%, ideal for saving money in dev).
        capacity_type = "SPOT"
    }
  }

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}