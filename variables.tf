variable "ec2_local_gateway_route_tables" {
  description = <<EOT
Map of ec2_local_gateway_route_tables, attributes below
Required:
    - local_gateway_id
    - mode
Optional:
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    local_gateway_id = string
    mode             = string
    region           = optional(string)
    tags             = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

