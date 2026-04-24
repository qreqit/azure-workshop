output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "Azure resource group name where resources will be created."
}

output "lab1" {
  value = {
    user_id             = module.lab01.user_id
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
    subscription_id      = module.lab02b.subscription_id
    effective_phase      = module.lab02b.effective_policy_phase
    require_policy_id    = module.lab02b.require_policy_assignment_id
    inherit_policy_id    = module.lab02b.inherit_policy_assignment_id
    remediation_task_id  = module.lab02b.inherit_policy_remediation_id
    resource_group_lock  = module.lab02b.resource_group_lock_id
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

output "lab6" {
  value = {
    resource_group_name     = module.lab06.resource_group_name
    vm_admin_password       = module.lab06.vm_admin_password
    lb_public_ip_address    = module.lab06.lb_public_ip_address
    appgw_public_ip_address = module.lab06.appgw_public_ip_address
  }
  description = "Outputs for Lab 6 including Load Balancer and App Gateway details."
  sensitive   = true
}


output "lab7" {
  value = {
    resource_group_name                = module.lab07.resource_group_name
    storage_account_name               = module.lab07.storage_account_name
    storage_account_primary_access_key = module.lab07.storage_account_primary_access_key
  }
  description = "Outputs for Lab 7 including storage account details."
  sensitive   = true
}

output "lab8" {
  value = {
    resource_group_name = module.lab08.resource_group_name
    vm_admin_password   = module.lab08.vm_admin_password
    vmss_name           = module.lab08.vmss_name
    vmss_public_ip      = module.lab08.vmss_public_ip
  }
  description = "Outputs for Lab 8 including VMSS details."
  sensitive   = true
}