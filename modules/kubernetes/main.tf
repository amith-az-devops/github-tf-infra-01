resource "azurerm_kubernetes_cluster" "aks_az" {
  name                = "aks-${var.baseName}-az"
  location            = var.location
  resource_group_name = var.resourceGroup
  dns_prefix          = "aks-az"

  default_node_pool {
    name                = "agentpool"
    node_count          = 1
    min_count           = 1
    max_count           = 3
    vm_size             = "Standard_D2_v5"
    auto_scaling_enabled = true
  }
  
  identity {
    type = "SystemAssigned"
  }

  oidc_issuer_enabled      = true
  workload_identity_enabled = true
  
}

output "kube_config" {
  value = azurerm_kubernetes_cluster.aks_az.kube_config_raw
  sensitive = true
}