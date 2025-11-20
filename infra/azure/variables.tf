variable "tenant_id" {
  type        = string
  description = "tenant id"
}

variable "subscription_id" {
  type        = string
  description = "subscription id"
}

variable "rg_name" {
  type        = string
  description = "name of the resource group"
}

variable "app_name" {
  type        = string
  description = "name of the application"
}

variable "location" {
  type        = string
  description = "location for the resources"
}

variable "default_node_pool_vm_size" {
  type        = string
  description = "type of the compute instance"
  default     = "Standard_D4s_v3"
}

variable "acr_name" {
  type        = string
  description = "name of the container registry"
  default     = "tanmaysn"
}

variable "acr_resource_group_name" {
  type        = string
  description = "name of the resource group for the container registry"
  default     = "tanmaysn-rg"
}