module "lab01" {
  source = "./lab01-entra-id"

  user_principal_name       = var.lab1.user_principal_name
  user_password             = var.lab1.user_password
  invited_user_display_name = var.lab1.invited_user_display_name
  invited_user_email        = var.lab1.invited_user_email
}

module "lab02a" {
  source = "./lab02a-manage-subscriptions-rbac"
}

module "lab02b" {
  source = "./lab02b-manage-governance"

  location = var.location
}

module "lab03" {
  source = "./lab3"

  location = var.location
}

module "lab04" {
  source = "./lab4"

  location = var.location
}

module "lab05" {
  source = "./lab05"

  location = var.location
}


module "lab06" {
  source   = "./lab06"
  location = var.location
}
module "lab07" {
  source        = "./lab07"
  location      = var.location
  my_ip_address = var.lab7.my_ip_address
}
module "lab08" {
  source   = "./lab08"
  location = var.location
}