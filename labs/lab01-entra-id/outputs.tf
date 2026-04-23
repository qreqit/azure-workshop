output "user_id" {
  value = azuread_user.main.object_id
}

output "group_id" {
  value = azuread_group.main.object_id
}

output "invitation_url" {
  value = azuread_invitation.guest.redeem_url
}