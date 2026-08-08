data "azurerm_resource_group" "rg" {

  for_each = var.nsg

  name = each.value.resource_group_name

}

resource "azurerm_network_security_group" "nsg" {

  for_each = var.nsg

  name = each.value.name

  location = data.azurerm_resource_group.rg[each.key].location

  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  tags = each.value.tags

}