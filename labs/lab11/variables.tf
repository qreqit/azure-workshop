variable "location" {
  type        = string
  nullable    = false
  description = "Azure region where resources will be created."
}

variable "ops_email_address" {
  type        = string
  nullable    = false
  description = "Email address for the operations team."
}
