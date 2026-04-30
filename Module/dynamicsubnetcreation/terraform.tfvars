# ------------------------------------------------------------------------------------------
subnets = {
    snet1 = {
        name = "subnet1"
    address_prefixes = ["10.0.1.0/24"]
    }

    snet2 = {
        name = "subnet2"
    address_prefixes = ["10.0.2.0/24"]
    }
}

# --------------------------------------------------------------------------------------------

vnet = {
    vnet1 = {
        vname = "vnet1"
        location = "westus"
        rg_name = "testrg"
        address = ["10.0.0.0/16"]
    }
    subnets = {
    snet1 = {
        name = "subnet1"
    address_prefixes = ["10.0.1.0/24"]
    }

    snet2 = {
        name = "subnet2"
    address_prefixes = ["10.0.2.0/24"]
    }
}
}