variable "location" {
  type        = string
  nullable    = false
  description = "Primary Azure region where resources will be created."
}

variable "secondary_location" {
  type        = string
  default     = "westus"
  nullable    = false
  description = "Secondary Azure region for disaster recovery."
}
