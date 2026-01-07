variable "aws_region" {
  description = "AWS region to deploy to"
  type        = string
  default     = "us-west-2"
}

variable "project_name" {
  description = "Prefix for resource names"
  type        = string
  default     = "cloud-infra-automation-lab"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 Key Pair name for SSH"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH (recommended: your public IP/32)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "tags" {
  description = "Extra tags"
  type        = map(string)
  default     = {}
}
