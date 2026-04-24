output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "Azure resource group name where resources will be created."
}

output "lab1" {
  value = {
    user_principal_name = module.lab01.user_principal_name
    user_password       = module.lab01.user_password
    user_id             = module.lab01.user_id
    invited_user_id     = module.lab01.invited_user_id
    invitation_url      = module.lab01.invitation_url
    group_id            = module.lab01.group_id
  }
  description = "The outputs for Lab 1."
  sensitive   = true
}

output "lab2a" {
  value = {
    management_group_id = module.lab02a.management_group_id
    helpdesk_group_id   = module.lab02a.helpdesk_group_id
    custom_role_id      = module.lab02a.custom_role_id
  }
  description = "Outputs for Lab 2a including management group and role details."
}

output "lab2b" {
  value = {
    resource_group_name = module.lab02b.resource_group_name
    require_policy_id   = module.lab02b.require_cost_center_policy_assignment_id
    inherit_policy_id   = module.lab02b.inherit_cost_center_policy_assignment_id
  }
  description = "Outputs for Lab 2b including resource group and policy assignment IDs."
}

output "lab3" {
  value = {
    resource_group_name = module.lab03.resource_group_name
    primary_disk_id     = module.lab03.primary_disk_id
    deployment_name     = module.lab03.template_deployment_name
  }
  description = "Outputs for Lab 3 including resource group and disk details."
}

output "lab4" {
  value = {
    resource_group_name     = module.lab04.resource_group_name
    core_vnet_name          = module.lab04.core_vnet_name
    manufacturing_vnet_name = module.lab04.manufacturing_vnet_name
    web_asg_id              = module.lab04.web_asg_id
    secure_nsg_id           = module.lab04.secure_nsg_id
    public_dns_zone_name    = module.lab04.public_dns_zone_name
    private_dns_zone_name   = module.lab04.private_dns_zone_name
  }
  description = "Outputs for Lab 4 including VNet and DNS details."
}

output "lab5" {
  value = {
    resource_group_name     = module.lab05.resource_group_name
    core_vnet_name          = module.lab05.core_vnet_name
    manufacturing_vnet_name = module.lab05.manufacturing_vnet_name
    core_vm_name            = module.lab05.core_vm_name
    manufacturing_vm_name   = module.lab05.manufacturing_vm_name
    vm_password             = module.lab05.vm_password
    route_table_name        = module.lab05.route_table_name
  }
  description = "Outputs for Lab 5 including VM and networking details."
  sensitive   = true
}
