resource "aws_codecatalyst_source_repository" "codecatalyst_source_repositories" {
  for_each = var.codecatalyst_source_repositories

  name         = each.value.name
  project_name = each.value.project_name
  space_name   = each.value.space_name
  description  = each.value.description
  region       = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

