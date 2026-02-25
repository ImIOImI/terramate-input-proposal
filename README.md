# Proposal: Centralized Bundle Input Definitions via `uses "inputs"`

## The Problem

In a multi-bundle repository, certain inputs appear across every bundle — `env`,
`productline`, `cluster_name`, etc. Each bundle either hardcodes the same
`options` list, or relies on a code-generation workaround to sync them from a
central source.

**Hardcoded approach (current):**

```hcl
# bundles/irsa-role/bundle.tm.hcl
define "bundle" {
  input "env" {
    type    = string
    options = ["dev", "stg", "prd", "b2c-dev", "b2c-stg", "b2c-prd", "data", "infra"]
    prompt  = "Environment"
  }

  input "cluster_name" {
    type    = string
    options = [
      "core-apps-dev-use1-primary",
      "core-apps-stg-use1-primary",
      # ... duplicated in every bundle that needs a cluster name
    ]
    prompt = "EKS Cluster Name"
  }
}
```

When a new environment or cluster is added, every bundle that references it must
be updated. The options list is not a single source of truth — it is duplicated
N times across N bundles.

**Code-generation workaround (current):**

The alternative is to use `generate_hcl` to bake a central options list into
each bundle directory as a `_tmgen-input-*.tm.hcl` file. This eliminates
duplication but introduces a sync step: `catalyst generate` must be run every
time the central list changes, and the generated files must be committed
alongside the source.

## The Proposal

Introduce two new constructs:

### 1. `define "input" "<name>"` — a reusable input definition

A top-level `define "input"` block that declares a named input with all of its
properties (`type`, `description`, `prompt`, `options`, `required_for_scaffold`,
`default`). This lives in a shared directory and is not tied to any specific
bundle.

```hcl
# objects/inputs/env.tm.hcl
define "input" "env" {
  type        = string
  description = "The environment name for the application we're configuring."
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
```

### 2. `uses "inputs" "<namespace>"` — import input definitions into a bundle

A `uses "inputs"` block inside `define "bundle"` that points to the directory
containing centralized input definitions. Each imported definition becomes
available under the given namespace.

```hcl
# bundles/example/bundle.tm.hcl
define "bundle" {
  uses "inputs" "default" {
    source = "/objects/inputs"
  }

  # All properties (type, description, prompt, options, required_for_scaffold)
  # are inherited from /objects/inputs/env.tm.hcl
  input "env" {
    source = default.env
  }

  # Bundle-specific overrides are still possible
  input "env_with_override" {
    source      = default.env
    description = "Override the description for this specific bundle."
  }
}
```

The `source` attribute on an `input` block pulls in the full definition from the
named input. Individual attributes can still be overridden inline when a bundle
needs to customize behavior.

## Repository Structure

```
.
├── objects/
│   └── inputs/                     # Centralized input definitions
│       ├── env.tm.hcl              # define "input" "env"
│       ├── productline.tm.hcl      # define "input" "productline"
│       └── cluster_name.tm.hcl     # define "input" "cluster_name"
├── components/
│   └── example/
│       ├── stack.tm.hcl
│       └── component.tm.hcl        # Consumes centralized inputs via uses "inputs"
└── bundles/
    └── example/
        ├── stack.tm.hcl
        └── bundle.tm.hcl           # Consumes centralized inputs via uses "inputs"
```

Both bundles and components can use `uses "inputs"` — this mirrors the existing
behavior of `uses "schemas"`, which is already supported in both `DefineBundle`
and `DefineComponent`.

## Why This Matters

- **Single source of truth**: `env` options live in exactly one place. Adding a
  new environment means editing one file, not N bundle files.
- **No sync step**: No `generate_hcl` workaround, no `_tmgen-*` files to
  commit, no risk of bundles drifting out of sync.
- **Consistent with existing patterns**: `uses "inputs"` mirrors the already-
  implemented `uses "schemas"` mechanism. The mental model is the same.
- **Composable**: Bundles can still override individual attributes when needed,
  so centralization does not sacrifice flexibility.

## Relationship to `uses "schemas"`

The existing `uses "schemas"` mechanism allows bundles to reference centrally
defined *types*. This proposal is complementary: `uses "inputs"` allows bundles
to reference centrally defined *inputs* — which include not just type
information but also the options, prompt text, and scaffold behavior that make
up the full user-facing definition of an input.
