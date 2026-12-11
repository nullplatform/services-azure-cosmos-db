variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  type = string
}

variable "cosmos_account_name" {
  type = string
}

variable "database_name" {
  type = string
}

variable "permissions" {
  type = list(object({
    container    = string
    access_level = string
  }))
  default = []
}

variable "all_containers" {
  type = bool
}

variable "principal_id" {
  description = "Principal id of the app's identity (np-<application id>-<environment>) the roles are granted to. Empty on unlink: destroy only needs the state."
  type        = string
  default     = ""
}

variable "identity_name" {
  description = "Name of that identity, reported in the link's results."
  type        = string
  default     = ""
}

variable "identity_client_id" {
  description = "Client id of that identity, reported in the link's results."
  type        = string
  default     = ""
}
