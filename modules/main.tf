module "ResourceGroup" {
  source = "./resourceGroup"
  baseName = "dev"
  location = "Central India"
}

module "KeyVault" {
  depends_on = [ module.ResourceGroup ]
  source = "./keyvault"
  baseName = "dev"
  location = "Central India"
  resourceGroup = "rg-dev-az"
}

module "ContainerRegistry" {
  depends_on = [ module.ResourceGroup ]
  source = "./containerRegistry"
  baseName = "dev"
  location = "Central India"
  resourceGroup = "rg-dev-az"
}

module "Kubernetes" {
  depends_on = [ module.ContainerRegistry ]
  source = "./kubernetes"
  baseName = "dev"
  location = "Central India"
  resourceGroup = "rg-dev-az" 
}

module "SqlServer" {
  depends_on = [ module.Kubernetes ]
  source = "./sqlserver"
  baseName = "dev"
  location = "Central India"
  resourceGroup = "rg-dev-az"
}