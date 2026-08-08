    data "azurerm_subnet" "subnet" {

  for_each = var.network_interfaces

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name

}

data "azurerm_public_ip" "pip" {

  for_each = var.network_interfaces

  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name

}

resource "azurerm_network_interface" "nic" {

  for_each = var.network_interfaces

  name                = each.value.name

  location            = each.value.location

  resource_group_name = each.value.resource_group_name

  ip_configuration {

    name = "ipconfig1"

    subnet_id = data.azurerm_subnet.subnet[each.key].id

    private_ip_address_allocation = each.value.private_ip_address_allocation

    private_ip_address = try(each.value.private_ip_address, null)

    public_ip_address_id = try(
      data.azurerm_public_ip.pip[each.key].id,
      null
    )

  }

  tags = each.value.tags

}