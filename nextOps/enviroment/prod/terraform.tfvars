resource_group = {
  rg = {
    rg_name = "prod_rg"
    rg_location = "centralindia"
  }
}

virtual_network = {
  vnet = {
    vnet_name = "prod_vnet"
    address_space = ["10.1.0.0/16"]
    rg_name = "prod_rg"
    rg_location = "centralindia"
  }
}

subnet = {
  subnet = {
    subnet_name = "prod_subnet"
    address_prefixes = ["10.1.1.0/24"]
    vnet_name = "prod_vnet"
    rg_name = "prod_rg"
  }
}

linux_virtual_machine = {
  vm = {
    vm_name = "prod_vm"
    vm_size = "Standard_B1s"
    admin_username = "azureuser"
    rg_name = "prod_rg"
    rg_location = "centralindia"
    vnet_name = "prod_vnet"
    subnet_name = "prod_subnet"
    public_ip_name = "prod_vm_public_ip"
    nsg_name = "prod_vm_nsg"
    ssh_source_address_prefix = "203.0.113.10/32"
  }
}
