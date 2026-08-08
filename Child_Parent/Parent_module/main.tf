module "resource_group" {
  source = "../child/resource_group"

  rg = var.rg
}

module "vnet" {
  source = "../child/vnet"

  depends_on = [module.resource_group]

  vnet = var.vnet
}


module "subnet" {
  source = "../child/subnet"
  depends_on = [ module.vnet ]
  subnets = var.subnets
}

module "nic" {
  source = "../child/network_interface"
  
   depends_on = [module.subnet, module.public_ip]

network_interfaces=  var.network_interfaces
   
 }
  
module "public_ip" {
  source = "../child/Public_ip"
 public_ips = var.public_ips
}
module "vm" {
  source = "../child/VM"
  depends_on = [ module.nic ]
 vms = var.vms 
}