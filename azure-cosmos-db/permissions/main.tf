data "azurerm_cosmosdb_account" "cosmos_account" {
  name                = var.cosmos_account_name
  resource_group_name = var.resource_group_name
}

data "azurerm_cosmosdb_sql_database" "cosmos_database" {
  name                = var.database_name
  resource_group_name = var.resource_group_name
  account_name        = data.azurerm_cosmosdb_account.cosmos_account.name
}

# The link grants Cosmos SQL roles to the app's identity of the environment
# (np-<application id>-<environment>, scripts/azure/ensure_app_identity), which
# the Azure App Service scope attaches to the Web App and its staging slot. It
# is passed in by principal id: nothing here reads a Web App, so an unlink
# still works after the scope or the app are gone.
# Container-level permissions (when all_containers is false)
resource "azurerm_cosmosdb_sql_role_assignment" "container_access" {
  for_each = var.all_containers ? {} : local.permissions_map

  resource_group_name = data.azurerm_cosmosdb_account.cosmos_account.resource_group_name
  account_name        = data.azurerm_cosmosdb_account.cosmos_account.name
  role_definition_id  = "${data.azurerm_cosmosdb_account.cosmos_account.id}/sqlRoleDefinitions/${local.role_definitions[each.value]}"
  principal_id        = var.principal_id
  scope               = "${data.azurerm_cosmosdb_account.cosmos_account.id}/dbs/${data.azurerm_cosmosdb_sql_database.cosmos_database.name}/colls/${each.key}"

  lifecycle {
    precondition {
      condition     = var.principal_id != ""
      error_message = "principal_id is empty: the app's identity was not resolved."
    }
  }
}

# Database-level permission (when all_containers is true)
resource "azurerm_cosmosdb_sql_role_assignment" "database_access" {
  count = var.all_containers ? 1 : 0

  resource_group_name = data.azurerm_cosmosdb_account.cosmos_account.resource_group_name
  account_name        = data.azurerm_cosmosdb_account.cosmos_account.name
  role_definition_id  = "${data.azurerm_cosmosdb_account.cosmos_account.id}/sqlRoleDefinitions/${local.role_definitions[local.database_access_level]}"
  principal_id        = var.principal_id
  scope               = "${data.azurerm_cosmosdb_account.cosmos_account.id}/dbs/${data.azurerm_cosmosdb_sql_database.cosmos_database.name}"

  lifecycle {
    precondition {
      condition     = var.principal_id != ""
      error_message = "principal_id is empty: the app's identity was not resolved."
    }
  }
}