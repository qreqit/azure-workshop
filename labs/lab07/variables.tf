variable "location" {
  type        = string
  nullable    = false
  description = "Azure region where resources will be created."
}

variable "my_ip_address" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "The IP address allowed to access the storage account."
}
