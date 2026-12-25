
resource "azurerm_network_interface_security_group_association" "nsg_association" {
    for_each = var.nsg_association_detail
  network_interface_id      = data.azurerm_network_interface.data_nic[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg_associaton[each.key].id
}