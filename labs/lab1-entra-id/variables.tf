variable "user_principal_name" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "The User Principal Name (UPN) for the new user. Must be formatted as an email address."
}

variable "user_password" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "The password for the created user."
}

variable "invited_user_display_name" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "The display name of the external guest user being invited."
}

variable "invited_user_email" {
  type        = string
  nullable    = false
  sensitive   = true
  description = "The email address of the external guest user to invite."
}
