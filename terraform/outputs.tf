output "cluster_name" {
  value = "${local.env}-${local.org}-${var.cluster-name}"
}

output "kubeconfig_command" {
  value = "aws eks update-kubeconfig --region ${var.aws-region} --name ${local.env}-${local.org}-${var.cluster-name}"
}
