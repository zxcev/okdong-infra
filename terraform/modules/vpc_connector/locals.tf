locals {

  min_instances  = var.min_throughput == null ? null : var.min_instances
  max_instances  = var.max_throughput == null ? null : var.max_instances
  min_throughput = var.min_throughput
  max_throughput = var.max_throughput
}
