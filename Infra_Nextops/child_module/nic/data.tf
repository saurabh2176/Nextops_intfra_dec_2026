data "azurerm_subnet" "data_subnet" {
    for_each = var.nic_detail
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}


data "azurerm_public_ip" "data_pub" {
    for_each = var.nic_detail
  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}