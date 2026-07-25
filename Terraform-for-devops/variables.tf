variable "key" {
  description = "Name of the SSH key pair in AWS"
  type        = string
  default     = "terra-key"
}

variable "public_key_path" {
  description = "Local path to the public SSH key file"
  type        = string
  default     = "terra-key.pub"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami" {
  description = "AMI ID for the ubuntu instance"
  type        = string
  default     = "ami-0bc151a94289adb52"
}

variable "volume" {
  description = "Root volume size in GB"
  type        = number
  default     = 8


}
variable "instance_name" {
  description = "Name of the instance"
  type        = string
  default     = "bijaya-automate"

}

variable "sg_name" {
  description = " Name of the security group"
  type        = string
  default     = "automate-sg"
}
variable "env" {
  default = "prd"
  type    = string

}
