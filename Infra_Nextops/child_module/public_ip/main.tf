resource "azurerm_public_ip" "publicip" {
    for_each = var.public_ip_detail
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method

}