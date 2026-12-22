variable "subscription_id" {
  description = "The UUID ID of the subscription"
  type        = string
}

variable "env" {
  description = "Environment name (e.g., test or prod)"
  type        = string
}

variable "resource_group_name" {
  description = "The resource group name for the tfstate"
  type        = string
  default     = "rg-terraform-state"
}

variable "storage_account_name" {
  description = "The storage account name for the tfstate"
  type        = string
}

variable "container_name" {
  description = "The container name for the tfstate"
  type        = string
}

variable "key" {
  description = "The key for the tfstate"
  type        = string
  default     = "terraform-init"
}

variable "tfstate_location" {
  description = "The location for the tfstate resources"
  type        = string
  default     = "switzerlandnorth"
}

variable "tenant_id" {
  description = "The ID of the tenant"
  type        = string
}

variable "client_id" {
  description = "The client ID for OIDC"
  type        = string
}

variable "use_oidc" {
  description = "Whether to use OIDC"
  type        = bool
}

variable "tfstate_allowed_subnet_ids" {
  description = "Subnet IDs allowed to reach the tfstate storage account, i.e. the GitHub runner subnet. It needs the Microsoft.Storage.Global service endpoint, so set this after 02_infrastructure/day-1 is applied."
  type        = list(string)
  default     = []
}

variable "tfstate_allowed_ip_rules" {
  description = "Public IPv4 addresses or CIDR ranges allowed to reach the tfstate storage account, e.g. the machine that runs Terraform by hand. Use plain IPs for single addresses; /31 and /32 are not accepted."
  type        = list(string)
  default     = []
}
