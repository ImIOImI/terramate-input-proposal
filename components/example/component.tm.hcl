define "component" "metadata" {
  class       = "example"
  name        = "Example Component"
  version     = "1.0.0"
  description = "Demonstrates centralized input definitions via uses \"inputs\" in a component."
}

define "component" {
  uses "inputs" "default" {
    source = "/objects/inputs"
  }

  # Sourced from /objects/inputs/env.tm.hcl
  input "env" {
    source = default.env
  }

  # Sourced from /objects/inputs/productline.tm.hcl
  input "productline" {
    source = default.productline
  }

  # Sourced from /objects/inputs/cluster_name.tm.hcl
  input "cluster_name" {
    source = default.cluster_name
  }

  # Component-specific input — defined inline as usual
  input "app_name" {
    type        = string
    description = "Unique name of the application."
    prompt      = "Application Name"
  }
}
