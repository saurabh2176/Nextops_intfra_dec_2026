rg_details={

    rg1={
        name="saurabh-rg-dev"
        location="japaneast"
    }
}

vnet_details={
    vnet1={
        name="saurabh-vnet-dev"
        location="japaneast"
        resource_group_name="saurabh-rg-dev"
        address_space=["10.0.0.0/16"]
    }
}

sub_details={
    sub1={
        name="frontend-dev"
        resource_group_name="saurabh-rg-dev"
        virtual_network_name="saurabh-vnet-dev"
        address_prefixes=["10.0.1.0/24"]
    }

        sub2={
        name="backend-dev"
        resource_group_name="saurabh-rg-dev"
        virtual_network_name="saurabh-vnet-dev"
        address_prefixes=["10.0.2.0/24"]
    }

            sub3={
        name="database-dev"
        resource_group_name="saurabh-rg-dev"
        virtual_network_name="saurabh-vnet-dev"
        address_prefixes=["10.0.3.0/24"]
    }
}

public_ip_details={
    publicip1={
        name="frontenvmip-dev"
        resource_group_name="saurabh-rg-dev"
        location="japaneast"
        allocation_method="Static"
    }
}

nsg_details={
    nsg1={
        name="frontendsg-dev"
        location="japaneast"
        resource_group_name="saurabh-rg-dev"
    }


}

nsg_rule_details={
    nsg_rule1={
        name="SSH"
        priority=100
        direction="Inbound"
        access="Allow"
        protocol="Tcp"
        source_port_range="*"
        destination_port_range="22"
        source_address_prefix="*"
        destination_address_prefix="*"
        resource_group_name="saurabh-rg-dev"
        network_security_group_name="frontendsg-dev"
    }

        nsg_rule2={
        name="HTTP"
        priority=102
        direction="Inbound"
        access="Allow"
        protocol="Tcp"
        source_port_range="*"
        destination_port_range="80"
        source_address_prefix="*"
        destination_address_prefix="*"
        resource_group_name="saurabh-rg-dev"
        network_security_group_name="frontendsg-dev"
    }
}

nic_details={
    nic1={
        name="dev_nic"
        location="japaneast"
        resource_group_name="saurabh-rg-dev"
        ip_conf_name="internal"
        subnet_name="frontend-dev"
        virtual_network_name="saurabh-vnet-dev"
        public_ip_name="frontenvmip-dev"
    }


}

nsg_association_details={
    nsg_association1={

        nic_name="dev_nic"
        resource_group_name="saurabh-rg-dev"
        nsg_name="frontendsg-dev"
    }
}


vm_details={
    vm1={
        vm_name="dev-frontend-vm"
        resource_group_name="saurabh-rg-dev"
        location="japaneast"
        size="Standard_D4_v5"
        admin_username="adminuser"
        admin_password="@73634635Na!"
        disable_password_authentication=false
        nic_name="dev_nic"
        caching="ReadWrite"
        storage_account_type="Standard_LRS"
      publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"


    }
}