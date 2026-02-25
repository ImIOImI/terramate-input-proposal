define "input" "productline" {
  type        = string
  description = <<-EOT
    Cost center for the deployed scaffold.
    See: https://sumersports.atlassian.net/wiki/spaces/Platform/pages/343801869/Cost+Tagging
  EOT
  prompt  = "Productline"
  options = [
    { name = "Athena",        value = "athena" },
    { name = "Brain",         value = "brain" },
    { name = "Consumer",      value = "consumer" },
    { name = "Data Ops",      value = "dataops" },
    { name = "Football Ops",  value = "footballops" },
    { name = "Payments",      value = "payments" },
    { name = "Platform Ops",  value = "platformops" },
    { name = "Player",        value = "player" },
    { name = "Teams",         value = "teams" },
  ]
}
