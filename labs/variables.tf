variable "resource_group_name" {
  type        = string
  default     = "project-workshop"
  nullable    = false
  description = "Resource group name where resource will be created"
}

variable "subscription_id" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "Azure account Subscription ID where resources will be created"
}

variable "tenant_id" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "Azure account Tenant ID"
}

variable "client_id" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "Azure Service Principal account ID"
}

variable "client_secret" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "Azure Service Principal client secret"
}

variable "location" {
  type        = string
  default     = "eastus"
  nullable    = false
  description = "The Azure region where resources will be created."
}

variable "secondary_location" {
  type        = string
  default     = "westus"
  nullable    = false
  description = "The secondary Azure region for disaster recovery."
}

variable "lab1" {
  type = object({
    user_principal_name       = string
    user_password             = string
    invited_user_display_name = string
    invited_user_email        = string
  })
  nullable    = false
  sensitive   = true
  description = "Configuration for Lab 1 including user details."
}

variable "lab7" {
  type = object({
    my_ip_address = string
  })
  nullable    = false
  sensitive   = true
  description = "Configuration for Lab 7 including IP restrictions."
}