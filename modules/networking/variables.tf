variable "name" {
  description = "Virtual network name."
  type        = string
}
variable "resource_group_name" {
  description = "Existing resource group name."
  type        = string
}
variable "location" {
  description = "Azure region."
  type        = string
}
variable "address_space" {
  description = "VNet address spaces in CIDR notation."
  type        = list(string)
}
variable "subnets" {
  description = "Map of subnet names to address prefixes."
  type        = map(string)
}
variable "tags" {
  description = "Tags applied to the virtual network."
  type        = map(string)
  default     = {}
}
