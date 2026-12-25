module "resource" {
    source = "../../child_module/rg"
    rg_detail = var.rg_details
  
}

module "vnet" {
    source = "../../child_module/vnet"
    vnet_detail = var.vnet_details
    depends_on = [module.resource]
}

module "subnet" {
    source = "../../child_module/subnet"
    sub_detail = var.sub_details
    depends_on = [module.vnet]
}

module "public_ip" {
    source = "../../child_module/public_ip"
    public_ip_detail = var.public_ip_details
    depends_on = [module.resource]
}

module "nsg" {
    source = "../../child_module/nsg"
    nsg_dtail = var.nsg_details
    depends_on = [module.resource]
}

module "nsg_rule" {
    source = "../../child_module/nsg_rule"
    nsg_rule_detail = var.nsg_rule_details
    depends_on = [module.nsg]
}

module "network_interface_card" {
    source = "../../child_module/nic"
    nic_detail=var.nic_details
    depends_on = [ module.subnet,module.public_ip ]
  
}

module "nsg_association_attached" {
    source = "../../child_module/nsg_association"
    nsg_association_detail=var.nsg_association_details
    depends_on = [ module.network_interface_card,module.nsg]
  
}

module "virtual_machine" {
    source = "../../child_module/vm"
    vm_detail = var.vm_details
    depends_on = [ module.network_interface_card ]
  
}
