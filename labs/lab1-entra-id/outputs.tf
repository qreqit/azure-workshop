output "user_principal_name" {
  value       = azuread_user.main.user_principal_name
  description = "The User Principal Name (UPN) of the created Azure AD user."
}

output "user_password" {
  value       = azuread_user.main.password
  description = "The password for the created user."
  sensitive   = true
}

output "user_id" {
  value       = azuread_user.main.object_id
  description = "The unique Object ID of the created user."
}

output "invited_user_id" {
  value       = azuread_invitation.guest.user_id
  description = "The Object ID of the guest user created by the invitation."
}

output "invitation_url" {
  value       = azuread_invitation.guest.redeem_url
  description = "The URL that the invited user can use to redeem their invitation."
}

output "group_id" {
  value       = azuread_group.main.id
  description = "The unique Object ID of the created Azure AD group."
}
