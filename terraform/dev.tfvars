aws-region = "eu-north-1"
env        = "dev"

cluster-name = "eks-cluster"

vpc-cidr-block = "10.0.0.0/16"
vpc-name       = "vpc"
igw-name       = "igw"

pub-subnet-count      = 3
pub-cidr-block        = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
pub-availability-zone = ["eu-north-1a", "eu-north-1b", "eu-north-1c"]
pub-sub-name          = "public-subnet"

pri-subnet-count      = 3
pri-cidr-block        = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
pri-availability-zone = ["eu-north-1a", "eu-north-1b", "eu-north-1c"]
pri-sub-name          = "private-subnet"

public-rt-name  = "public-route-table"
private-rt-name = "private-route-table"
eip-name        = "eip"
ngw-name        = "nat-gateway"
eks-sg          = "dev-eks-sg"

# EKS
is-eks-cluster-enabled  = true
cluster-version         = "1.37"
endpoint-private-access = true
endpoint-public-access  = true

ondemand_instance_types = ["t3.small"]
spot_instance_types     = ["t3.small"]

desired_capacity_on_demand = 2
min_capacity_on_demand     = 2
max_capacity_on_demand     = 2

desired_capacity_spot = 0
min_capacity_spot     = 0
max_capacity_spot     = 1

addons = [
  { name = "vpc-cni" },
  { name = "coredns" },
  { name = "kube-proxy" }
]