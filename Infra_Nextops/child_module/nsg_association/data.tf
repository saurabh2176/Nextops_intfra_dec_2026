data "azurerm_network_interface" "data_nic" {
    for_each = var.nsg_association_detail
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}


data "azurerm_network_security_group" "nsg_associaton" {
    for_each = var.nsg_association_detail
  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}