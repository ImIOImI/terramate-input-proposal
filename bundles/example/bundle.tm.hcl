define "bundle" "metadata" {
  class       = "example"
  version     = "1.0.0"
  name        = "Example Bundle"
  description = "Demonstrates centralized input definitions via uses \"inputs\"."
}

define "bundle" {
  uses "inputs" "default" {
    source = "/objects/inputs"
  }

  # Sourced from /objects/inputs/env.tm.hcl — type, description, prompt,
  # options, and required_for_scaffold are all inherited from the central definition.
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

  # Bundle-specific input — defined inline as usual
  input "app_name" {
    type                  = string
    description           = "Unique name of the application."
    prompt                = "Application Name"
    required_for_scaffold = true
  }

  scaffolding {
    path = "/infra/tofu/${tm_slug(bundle.input.app_name.value)}/${tm_slug(bundle.input.env.value)}"
    name = tm_slug(bundle.input.app_name.value)
  }
}

define bundle stack "example" {
  metadata {
    path = "${tm_slug(bundle.input.app_name.value)}/${tm_slug(bundle.input.env.value)}"

    name        = "${bundle.input.app_name.value} (${bundle.input.env.value})"
    description = "Example stack for ${bundle.input.app_name.value} in ${bundle.input.env.value}"

    tags = [
      bundle.input.env.value,
      bundle.input.productline.value,
    ]
  }

  component "example" {
    source = "/components/example"

    inputs {
      app_name     = bundle.input.app_name.value
      env          = bundle.input.env.value
      productline  = bundle.input.productline.value
      cluster_name = bundle.input.cluster_name.value
    }
  }
}
