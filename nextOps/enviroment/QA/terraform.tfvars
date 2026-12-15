resource_group = {
  rg = {
    rg_name = "qa_rg"
    rg_location = "centralindia"
  }
}

virtual_network = {
  vnet = {
    vnet_name = "qa_vnet"
    address_space = ["10.2.0.0/16"]
    rg_name = "qa_rg"
    rg_location = "centralindia"
  }
}

subnet = {
  subnet = {
    subnet_name = "qa_subnet"
    address_prefixes = ["10.2.1.0/24"]
    vnet_name = "qa_vnet"
    rg_name = "qa_rg"
  }
}

linux_virtual_machine = {
  vm = {
    vm_name = "qa_vm"
    vm_size = "Standard_B1s"
    admin_username = "azureuser"
    rg_name = "qa_rg"
    rg_location = "centralindia"
    vnet_name = "qa_vnet"
    subnet_name = "qa_subnet"
    public_ip_name = "qa_vm_public_ip"
    nsg_name = "qa_vm_nsg"
    ssh_source_address_prefix = "203.0.113.10/32"
  }
}
