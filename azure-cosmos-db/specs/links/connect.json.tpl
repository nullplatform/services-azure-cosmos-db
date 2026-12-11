{
  "name": "Connect",
  "slug": "connect",
  "dimensions": {},
  "scopes": {},
  "assignable_to": "any",
  "use_default_actions": true,
  "selectors": {
    "category": "Database",
    "imported": false,
    "provider": "Azure",
    "sub_category": "NoSQL Database"
  },
  "attributes": {
    "schema": {
      "type": "object",
      "$schema": "http://json-schema.org/draft-07/schema#",
      "required": [],
      "properties": {
        "target": {
          "type": "array",
          "title": "Containers",
          "description": "Select containers to apply this link",
          "uniqueItems": true,
          "editableOn": [
            "create"
          ],
          "items": {
            "type": "object",
            "properties": {
              "container": {
                "type": "string",
                "additionalKeywords": {
                  "enum": "if (.service.attributes.containers | type == \"array\" and length > 0) then [.service.attributes.containers[].container_name] else [\"No containers available\"] end"
                }
              },
              "accessLevel": {
                "type": "string",
                "title": "Access Level",
                "description": "read: Cosmos DB Built-in Data Reader. read/write: Built-in Data Contributor.",
                "enum": [
                  "read/write",
                  "read"
                ],
                "default": "read/write",
                "editableOn": [
                  "create",
                  "update"
                ]
              }
            }
          }
        },
        "allContainers": {
          "type": "boolean",
          "title": "All Containers",
          "description": "Apply this link to all containers",
          "default": false,
          "editableOn": [
            "create",
            "update"
          ]
        },
        "endpoint": {
          "type": "string",
          "title": "Endpoint",
          "description": "Account endpoint, for the Cosmos SDK",
          "visibleOn": [
            "read"
          ],
          "export": {
            "type": "environment_variable",
            "target": "COSMOS_ENDPOINT",
            "secret": false
          }
        },
        "database": {
          "type": "string",
          "title": "Database",
          "description": "Database name",
          "visibleOn": [
            "read"
          ],
          "export": {
            "type": "environment_variable",
            "target": "COSMOS_DATABASE",
            "secret": false
          }
        },
        "identity": {
          "type": "string",
          "title": "Identity",
          "description": "The app's identity in this environment (np-<application id>-<environment>) the roles are granted to. The Azure App Service scope sets its client id as AZURE_CLIENT_ID.",
          "visibleOn": [
            "read"
          ]
        }
      }
    },
    "values": {}
  }
}
