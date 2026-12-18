
data "aws_caller_identity" "current" {}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "iam_user_arn" {
  value = data.aws_caller_identity.current.arn
}

resource "aws_instance" "fashion_cube" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name
  iam_instance_profile   = var.iam_instance_profile

  tags = {
    Name = "fashion-cube-demo"
  }
  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_instance" "fashion_cube_new" {
  count = var.create_new_instance ? 1 : 0

  ami                    = aws_ami_from_instance.fashion_cube_ami.id
  instance_type          = "t3.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name
  iam_instance_profile   = var.iam_instance_profile

  user_data = <<-EOF
    #!/bin/bash
    set -euxo pipefail

    apt-get update -y
    apt-get install -y docker.io awscli

    systemctl enable --now docker

    aws ecr get-login-password --region us-east-1 | \
      docker login --username AWS --password-stdin \
      984381715890.dkr.ecr.us-east-1.amazonaws.com

    docker pull 984381715890.dkr.ecr.us-east-1.amazonaws.com/fashion-cube:latest
docker rm -f fashion-cube || true
    docker run -d \
      --name fashion-cube \
      --restart unless-stopped \
      -p 80:80 \
      984381715890.dkr.ecr.us-east-1.amazonaws.com/fashion-cube:latest
  EOF

  tags = {
    Name = "fashion-cube-new"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_security_group" "fashion_cube_sg" {
  name        = "launch-wizard-18"
  description = "launch-wizard-18 created 2026-11-27T06:31:34.895Z"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["111.93.156.218/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
output "ec2_instance_id" {
  description = "Fashion Cube EC2 instance ID"
  value       = aws_instance.fashion_cube.id
}

output "ec2_instance_type" {
  description = "Fashion Cube EC2 instance type"
  value       = aws_instance.fashion_cube.instance_type
}

resource "aws_ami_from_instance" "fashion_cube_ami" {
  name               = "fashion-cube-ami-20261218"
  source_instance_id = aws_instance.fashion_cube.id

  tags = {
    Name        = "fashion-cube-ami"
    Environment = "learning"
    Project     = "fashion-cube"
  }

  lifecycle {
    prevent_destroy = true
  }
}

output "fashion_cube_ami_id" {
  description = "AMI ID created from the Fashion Cube EC2 instance"
  value       = aws_ami_from_instance.fashion_cube_ami.id
}
