variable "name_prefix" {
  description = "Short project prefix used in resource names."
  type        = string
  default     = "portfolio"
}
variable "environment" {
  description = "Deployment environment identifier."
  type        = string
  default     = "dev"
  validation {
    condition     = contains(["dev", "uat", "prod"], var.environment)
    error_message = "environment must be dev, uat, or prod."
  }
}
variable "location" {
  description = "Azure region for the resource group."
  type        = string
  default     = "Central India"
}
variable "tags" {
  description = "Governance tags applied to resources."
  type        = map(string)
  default = {
    managed_by = "terraform"
    workload   = "portfolio"
  }
}
