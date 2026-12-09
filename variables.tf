variable "codecatalyst_source_repositories" {
  description = <<EOT
Map of codecatalyst_source_repositories, attributes below
Required:
    - name
    - project_name
    - space_name
Optional:
    - description
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    name         = string
    project_name = string
    space_name   = string
    description  = optional(string)
    region       = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

