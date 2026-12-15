module "azurerm_resource_group" {
    source = "../../module/azurerm_resource_group"
    rg = var.resource_group
}

module "azurerm_virtual_network" {
    depends_on = [module.azurerm_resource_group]
    source = "../../module/azurerm_virtual_network"
    vnet = var.virtual_network
}

module "azurerm_subnet" {
    depends_on = [module.azurerm_virtual_network]
    source = "../../module/azurerm_subnet"
    subnet = var.subnet
}

module "azurerm_linux_virtual_machine" {
    depends_on = [module.azurerm_subnet]
    source = "../../module/azurerm_linux_virtual_machine"
    vm = var.linux_virtual_machine
    admin_password = var.admin_password
}
