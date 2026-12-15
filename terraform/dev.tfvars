aws_region          = "eu-north-1"
cluster_name        = "dev-eks-cluster"
kubernetes_version  = "1.33"
vpc_cidr            = "10.0.0.0/16"
node_instance_types = ["t3.small"]
node_desired_size   = 2
node_min_size       = 2
node_max_size       = 3
addons              = ["vpc-cni", "coredns", "kube-proxy"]

# Your laptop IAM user ARN, from: aws sts get-caller-identity
admin_principal_arn = ""
