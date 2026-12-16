variable "oracle_database_system_versions_lookup" {
  description = <<EOT
Map of oracle_database_system_versions_lookup, attributes below
Required:
    - location
Optional:
    - database_software_image_supported
    - database_system_shape
    - shape_family
    - storage_management
    - upgrade_supported
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location                          = string
    database_software_image_supported = optional(bool)
    database_system_shape             = optional(string)
    shape_family                      = optional(string)
    storage_management                = optional(string)
    upgrade_supported                 = optional(bool)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_database_system_versions_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_database_system_versions_lookup : (
        v.database_system_shape == null || (contains(["VM.Standard.x86"], v.database_system_shape))
      )
    ])
    error_message = "must be one of: \"VM.Standard.x86\""
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_database_system_versions_lookup : (
        v.shape_family == null || (contains(["EXADATA", "EXADB_XS", "SINGLENODE", "VIRTUALMACHINE"], v.shape_family))
      )
    ])
    error_message = "must be one of: \"EXADATA\", \"EXADB_XS\", \"SINGLENODE\", \"VIRTUALMACHINE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_database_system_versions_lookup : (
        v.storage_management == null || (contains(["LVM"], v.storage_management))
      )
    ])
    error_message = "must be one of: \"LVM\""
  }
}

