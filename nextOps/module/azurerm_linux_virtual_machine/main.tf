data "azurerm_subnet" "subnet" {
    for_each = var.vm
    name = each.value.subnet_name
    virtual_network_name = each.value.vnet_name
    resource_group_name = each.value.rg_name
}

resource "azurerm_public_ip" "public_ip" {
    for_each = var.vm
    name = each.value.public_ip_name
    location = each.value.rg_location
    resource_group_name = each.value.rg_name
    allocation_method = "Static"
    sku = "Standard"
}

data "azurerm_public_ip" "public_ip" {
    for_each = var.vm
    name = azurerm_public_ip.public_ip[each.key].name
    resource_group_name = each.value.rg_name
}

resource "azurerm_network_security_group" "nsg" {
    for_each = var.vm
    name = each.value.nsg_name
    location = each.value.rg_location
    resource_group_name = each.value.rg_name

    security_rule {
        name = "allow_ssh"
        priority = 100
        direction = "Inbound"
        access = "Allow"
        protocol = "Tcp"
        source_port_range = "*"
        destination_port_range = "22"
        source_address_prefix = each.value.ssh_source_address_prefix
        destination_address_prefix = "*"
    }
}

resource "azurerm_network_interface" "nic" {
    for_each = var.vm
    name = "${each.value.vm_name}_nic"
    location = each.value.rg_location
    resource_group_name = each.value.rg_name

    ip_configuration {
        name = "${each.value.vm_name}_ip_config"
        subnet_id = data.azurerm_subnet.subnet[each.key].id
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id = data.azurerm_public_ip.public_ip[each.key].id
    }
}

resource "azurerm_network_interface_security_group_association" "nsg_association" {
    for_each = var.vm
    network_interface_id = azurerm_network_interface.nic[each.key].id
    network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}

resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.vm
    name = each.value.vm_name
    computer_name = each.value.vm_name
    size = each.value.vm_size
    location = each.value.rg_location
    resource_group_name = each.value.rg_name
    admin_username = each.value.admin_username
    admin_password = var.admin_password
    disable_password_authentication = false
    network_interface_ids = [azurerm_network_interface.nic[each.key].id]

    os_disk {
        caching = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    source_image_reference {
        publisher = "Canonical"
        offer = "0001-com-ubuntu-server-jammy"
        sku = "22_04-lts-gen2"
        version = "latest"
    }

    depends_on = [azurerm_network_interface_security_group_association.nsg_association]
}
