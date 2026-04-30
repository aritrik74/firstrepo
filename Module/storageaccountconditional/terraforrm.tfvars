name = "storage1"
resource_group_name = "rg1"
location = "westus"
account_tier = "Standard"
account_replication_type = "GRS"
nwrules_defaultaction = "Allow"

---------------------------------------------------------------
storgae_account_map = {
    st1 ={
storagename = "storage1"
resource_group_name = "rg1"
location = "westus"
account_tier = "Standard"
account_replication_type = "GRS"
# network_rules ={
# default_action = "Deny"
# }
}

    st2 ={
storagename = "storage2"
resource_group_name = "rg1"
location = "westus"
account_tier = "Standard"
account_replication_type = "GRS"
network_rules ={
default_action = "Deny"
}
}
}