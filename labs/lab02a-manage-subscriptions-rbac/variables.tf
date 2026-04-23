variable "management_group_id" {
  description = "Unique management group ID in your tenant."
  type        = string
  default     = "az104-mg1"
}

variable "management_group_display_name" {
  description = "Display name for the management group."
  type        = string
  default     = "az104-mg1"
}

variable "helpdesk_group_name" {
  description = "Display name of the Entra security group for Help Desk."
  type        = string
  default     = "Help Desk"
}
