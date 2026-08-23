#environment-dev
module "dev-infra"{
    source= "./infra-app"
    env = "dev"
    bucket_name = "infra-app-bucket"
    instance_count = 1
    instance_type = "t2.micro"
    ec2_ami_id= "ami-0bc151a94289adb52" #ubuntu
    hash_key = "studentID"
    public_key_path = "./infra-app/terra-key.pub"
}

#environment-stg
module "stg-infra"{
    source= "./infra-app"
    env = "stg"
    bucket_name = "infra-app-bucket"
    instance_count = 1
    instance_type = "t2.small"
    ec2_ami_id= "ami-0bc151a94289adb52" #ubuntu
    hash_key = "studentID"
    public_key_path = "./infra-app/terra-key.pub"
}

#environment-prd
module "prd-infra"{
    source= "./infra-app"
    env = "prd"
    bucket_name = "infra-app-bucket"
    instance_count = 2
    instance_type = "t2.medium"
    ec2_ami_id= "ami-0bc151a94289adb52" #ubuntu
    hash_key = "studentID"
    public_key_path = "./infra-app/terra-key.pub"
}