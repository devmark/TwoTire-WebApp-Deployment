terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}


data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

data "aws_vpc" "default" {
  default = true
}


resource "aws_key_pair" "my_key" {
  key_name   = "ec2-key"
  public_key = var.ssh_public_key
}

resource "aws_security_group" "TwoTireSG" {
  name        = "TwoTireSG"
  description = "Allow inbound traffic"
  vpc_id      = data.aws_vpc.default.id


  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ingress {
    description = "Allow HTTP traffic for Jenkins"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["var.my_ip"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami             = data.aws_ami.ubuntu.id
  instance_type   = "t3.micro"
  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.TwoTireSG.name]
  user_data       = file("${path.module}/scripts/bootstrap.sh")

  tags = {
    Name = "WebServer"
  }
}

