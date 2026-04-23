variable "location" {
  description = "Azure region for the demo resource group."
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Resource group name used for governance lab artifacts."
  type        = string
  default     = "az104-rg2"
}

variable "required_tag_name" {
  description = "Tag name required by built-in Azure Policies."
  type        = string
  default     = "Cost Center"
}

variable "required_tag_value" {
  description = "Tag value used by governance policy assignments."
  type        = string
  default     = "000"
}

variable "policy_phase" {
  description = "Lab policy phase: 'require' for Task 2, 'inherit' for Task 3 (final state)."
  type        = string
  default     = "inherit"

  validation {
    condition     = contains(["require", "inherit"], var.policy_phase)
    error_message = "policy_phase must be either 'require' or 'inherit'."
  }
}

variable "lock_name" {
  description = "Management lock name."
  type        = string
  default     = "rg-lock"
}
