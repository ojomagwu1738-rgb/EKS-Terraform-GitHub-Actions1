aws_region          = "eu-north-1"
cluster_name        = "prod-eks-cluster"
kubernetes_version  = "1.33"
vpc_cidr            = "10.1.0.0/16"
node_instance_types = ["t3.small"]
node_desired_size   = 2
node_min_size       = 2
node_max_size       = 4
addons              = ["vpc-cni", "coredns", "kube-proxy"]

# Your laptop IAM user gets kubectl admin (GitHub Actions creates the cluster)
admin_principal_arn = "arn:aws:iam::653240455196:user/Ojima2"
