locals {
  db_port         = var.db_type == "POSTGRES" ? 5432 : var.db_type == "MYSQL" ? 3306 : 5432
  _db_version_str = replace(tostring(var.db_version), "\\.", "_")

  db = "${var.db_type}_${local._db_version_str}"

  name_prefix = "${var.name_prefix}-${var.service_name}"
}
