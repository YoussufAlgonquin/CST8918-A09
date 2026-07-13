variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "cst8918-a09-rg"
}

variable "location" {
  description = "Azure region to deploy resources into"
  type        = string
  default     = "canadacentral"
}

variable "storage_account_name" {
  description = "Name of the Azure storage account (must be globally unique, lowercase, 3-24 chars)"
  type        = string
  default     = "cst8918a09storage"
}
