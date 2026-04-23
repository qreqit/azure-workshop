variable "user_principal_name" {
  type = string
}

variable "user_password" {
  type      = string
  sensitive = true
}

variable "invited_user_display_name" {
  type = string
}

variable "invited_user_email" {
  type = string
}