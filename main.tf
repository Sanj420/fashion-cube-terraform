
data "aws_caller_identity" "current" {}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "iam_user_arn" {
  value = data.aws_caller_identity.current.arn
}

resource "aws_instance" "fashion_cube" {
  ami                    = "ami-0c30b7300f5fb34cd"
  instance_type          = "t3.micro"
  subnet_id              = "subnet-0897d902c39277920"
  vpc_security_group_ids = ["sg-0834dd0804bcede64"]
  key_name               = "keypairtest"
  iam_instance_profile   = "FashionCubeEC2Role"

  tags = {
    Name = "fashion-cube-demo"
  }
  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_security_group" "fashion_cube_sg" {
  name        = "launch-wizard-18"
  description = "launch-wizard-18 created 2026-11-27T06:31:34.895Z"
  vpc_id      = "vpc-098b6cf92ea6b4e0e"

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
