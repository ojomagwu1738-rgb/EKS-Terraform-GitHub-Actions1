variable "aws_region" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "kubernetes_version" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "node_instance_types" {
  type = list(string)
}

variable "node_desired_size" {
  type = number
}

variable "node_min_size" {
  type = number
}

variable "node_max_size" {
  type = number
}

variable "addons" {
  type = list(string)
}

# IAM user/role that should get kubectl admin access (optional).
variable "admin_principal_arn" {
  type    = string
  default = ""
}

# test

# test
