terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.31.0"
    }
  }
}

provider "azurerm" {
  features {
  }
  # Configuration options
  subscription_id = "d142c4c7-733e-4ee6-9bb4-bcbe829e13c2"
}
module "rg" {
  source = "./resourcegroup"
}

module "sqlserver" {
  source                       = "./sqlserver"
  ispublicenabled              = var.enablepublicaccessforsql
  administrator_login          = "admganesh"
  administrator_login_password = "Supersonic011!"
  rgname                       = module.rg.rgname
  rglocation                   = module.rg.rglocation
}

module "sql_db_with_elasticpool" {
  count=  var.is_elastic_pool_required == "yes" ? 1 : 0
  source          = "./sqldbwithpool"
  db1_name        = var.sql_db_name
  server_id       = module.sqlserver.sql_server_id
  rgname          = module.rg.rgname
  rglocation      = module.rg.rglocation
  sql_server_name = module.sqlserver.sqlserver_name
  ep_name         = var.ep_name
  #not sure why it says its a list??
  #elasticpoolid = module.elastic_pool[0]._elasticpoolid
}

module "sql_db_without_elasticpool" {
  count     = var.is_elastic_pool_required != "yes" ? 1 : 0
  source    = "./sqldbwithoutpool"
  db1_name  = var.sql_db_name
  server_id = module.sqlserver.sql_server_id

}