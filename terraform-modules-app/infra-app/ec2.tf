#key pair (login)

resource "aws_key_pair" "my_key_new" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file(var.public_key_path)

  tags = {
    Environment = var.env
  }
}

#VPC and Security Group
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_group" {
  name   = "${var.env}-infra-app-sg"
  vpc_id = aws_default_vpc.default.id #interpolation
  #inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH Open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP Open"
  }
  #outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all out"
  }

  tags = {
    Name = "${var.env}-infra-app-sg"
  }
}

#ec2 instance

resource "aws_instance" "my_instance" {
  count      = var.instance_count
  depends_on = [aws_security_group.my_security_group, aws_key_pair.my_key_new]

  key_name        = aws_key_pair.my_key_new.key_name                #explicit reference, it works without using depends_on
  security_groups = [aws_security_group.my_security_group.name] #explicit reference, it works without using depends_on
  instance_type   = var.instance_type
  ami             = var.ec2_ami_id

  root_block_device {
    volume_size = var.env == "prd" ? 20 : 10
    volume_type = "gp3"
  }
  tags = {
    Name        = "${var.env}-infra-app-ec2-instance"
    Environment = var.env
  }
}

#resource aws_instance my_imported_instance{
# ami = "unknown"
# instance_type = "unknown"
#}