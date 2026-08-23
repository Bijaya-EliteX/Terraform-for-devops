variable "env" {
  description = " This is the environment for my infra "
  type        = string
}
variable "bucket_name" {
  description = "This is the bucket name for my infra app"
  type        = string
}
variable "instance_count" {
  description = "this is the number of count of instances"
  type        = number
}

variable "instance_type" {
  description = "this is the type of instance that being used in this infrastructure."
  type        = string
}

variable "ec2_ami_id" {
  description = "this is the instance ami id"
  type        = string
}

variable "hash_key" {
  description = " this is the hash key for this app"
  type        = string
}

variable "public_key_path" {
  description = " this is the place for the public key"
  type = string
}