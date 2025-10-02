resource "azurerm_mssql_elasticpool" "elasticpool" {
  #I feel like asking elastic pool for YES/NO  is a no brainer then there's no way I could check if EP exists and then assign it to DB 
  #count               = var.is_elastic_pool_required == "yes" ? 1 : 0
  name                =   var.ep_name
  resource_group_name = var.rgname
  location                   = var.rglocation
  server_name         = var.sql_server_name
  max_size_gb = 4.8828125
  sku {
    #Basic DTU tiered ElasticPool
    name   = "BasicPool"
    capacity = 50
    tier     = "Basic"
  }
  per_database_settings {
    min_capacity = 0
    max_capacity = 5
  }
}

resource "azurerm_mssql_database" "sqldb_1" {
  name= var.db1_name
  server_id = var.server_id
  elastic_pool_id = azurerm_mssql_elasticpool.elasticpool.id
}


