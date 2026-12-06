# Terraform Modules

- `resource-group/`: implemented reusable resource group module used by the root configuration.
- `networking/`: implemented reusable VNet and subnet module. It is not invoked by the root configuration yet.

Before adding a module to a live root deployment, validate provider compatibility, CIDR allocation, naming, tags, RBAC and policy requirements.
