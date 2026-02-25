define "input" "env" {
  type        = string
  description = "The environment name for the application we're configuring (dev, stg, prd, etc...)"
  prompt      = "Short environment name:"
  options = [
    { name = "Development",     value = "dev" },
    { name = "Staging",         value = "stg" },
    { name = "Production",      value = "prd" },
    { name = "B2C Development", value = "b2c-dev" },
    { name = "B2C Staging",     value = "b2c-stg" },
    { name = "B2C Production",  value = "b2c-prd" },
    { name = "Data",            value = "data" },
    { name = "Infrastructure",  value = "infra" },
  ]
  required_for_scaffold = true
}
