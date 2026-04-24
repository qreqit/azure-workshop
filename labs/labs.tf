module "lab01" {
  source = "./lab1-entra-id"

  user_principal_name       = var.lab1.user_principal_name
  user_password             = var.lab1.user_password
  invited_user_display_name = var.lab1.invited_user_display_name
  invited_user_email        = var.lab1.invited_user_email
}

module "lab02a" {
  source = "./lab2a-rbac"
}

module "lab02b" {
  source = "./lab2b-governance"

  location = var.location
}

module "lab03" {
  source = "./lab3-arm-templates"

  location = var.location
}

module "lab04" {
  source = "./lab4-networking"

  location = var.location
}

module "lab05" {
  source = "./lab5-vm-networking"

  location = var.location
}


module "lab06" {
  source   = "./lab6-load-balancing"
  location = var.location
}
module "lab07" {
  source        = "./lab7-storage-security"
  location      = var.location
  my_ip_address = var.lab7.my_ip_address
}
module "lab08" {
  source   = "./lab8-vmss-autoscale"
  location = var.location
}