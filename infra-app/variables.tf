variable "env" {
  description = "this is env for my infra"
  type        = string
}

variable "bucket_name" {
  description = "this is bucket name for my infra"
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
}

variable "instance_type" {
  description = "this is instance type for my infra"
  type        = string
}

variable "ec2_ami_id" {
  description = "this is ami id for my infra"
  type        = string
}

variable "hash_key" {
  description = "Hash key for DynamoDB table"
  type        = string
}

variable "my_ip" {
  description = "my public ip, allowed to ssh (example: 1.2.3.4/32)"
  type        = string
}
