terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-1"
}

# Mengambil AMI Amazon Linux 2023 terbaru secara otomatis
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# Security Group untuk akses SSH
resource "aws_security_group" "ssh_sg" {
  name        = "simple-server-ssh-sg"
  description = "Mengizinkan akses SSH (port 22)"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Untuk produksi, ganti dengan IP_ANDA/32
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "simple-server-ssh-sg"
  }
}

# EC2 Instance t2.micro
resource "aws_instance" "simple_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.ssh_sg.id]

  tags = {
    Name = "simple-server"
  }
}

output "instance_id" {
  description = "ID dari EC2 instance yang dibuat"
  value       = aws_instance.simple_server.id
}

output "instance_public_ip" {
  description = "Public IP dari EC2 instance yang dibuat"
  value       = aws_instance.simple_server.public_ip
}