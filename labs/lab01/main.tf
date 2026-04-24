data "azuread_client_config" "current" {}

resource "azuread_user" "main" {
  user_principal_name = var.user_principal_name
  display_name        = "az104-user1"
  password            = var.user_password
  account_enabled     = true
  job_title           = "IT Lab Administrator"
  department          = "IT"
  usage_location      = "US"
}

resource "azuread_invitation" "guest" {
  user_display_name  = var.invited_user_display_name
  user_email_address = var.invited_user_email
  redirect_url       = "https://portal.azure.com"

  message {
    body = "Welcome to Azure and our group project"
  }
}

resource "azuread_group" "main" {
  display_name     = "IT Lab Administrators"
  description      = "Administrators that manage the IT lab"
  security_enabled = true

  owners = [data.azuread_client_config.current.object_id]

  members = [
    azuread_user.main.object_id,
    azuread_invitation.guest.user_id,
  ]
}
