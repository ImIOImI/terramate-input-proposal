define "input" "cluster_name" {
  type        = string
  description = "EKS cluster name where the service account will run."
  prompt      = "EKS Cluster Name"
  options = [
    { name = "core-apps-dev-use1-primary",          value = "core-apps-dev-use1-primary" },
    { name = "core-apps-stg-use1-primary",          value = "core-apps-stg-use1-primary" },
    { name = "core-apps-prd-use1-primary",          value = "core-apps-prd-use1-primary" },
    { name = "consumer-dev-use1-primary",           value = "consumer-dev-use1-primary" },
    { name = "consumer-stg-use1-primary",           value = "consumer-stg-use1-primary" },
    { name = "consumer-prd-use1-primary",           value = "consumer-prd-use1-primary" },
    { name = "data-ops-use1-primary",               value = "data-ops-use1-primary" },
    { name = "data-lab-use1-primary",               value = "data-lab-use1-primary" },
    { name = "athena-landing-zone-use1-primary",    value = "athena-landing-zone-use1-primary" },
    { name = "infra-core-use1-primary",             value = "infra-core-use1-primary" },
  ]
}
