
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "AMI ID for Fashion Cube EC2"
  type        = string
  default     = "ami-0c30b7300f5fb34cd"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Subnet ID for Fashion Cube EC2"
  type        = string
  default     = "subnet-0897d902c39277920"
}

variable "security_group_id" {
  description = "Fashion Cube security group ID"
  type        = string
  default     = "sg-0834dd0804bcede64"
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "keypairtest"
}

variable "iam_instance_profile" {
  description = "IAM instance profile for EC2"
  type        = string
  default     = "FashionCubeEC2Role"
}
variable "vpc_id" {
  description = "VPC ID for Fashion Cube security group"
  type        = string
  default     = "vpc-098b6cf92ea6b4e0e"
}
variable "create_new_instance" {
  description = "Whether to create a new Fashion Cube EC2 instance"
  type        = bool
  default     = false
}
