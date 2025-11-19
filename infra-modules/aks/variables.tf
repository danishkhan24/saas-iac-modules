variable "name" {
  description = "Name of the AKS cluster"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group where AKS will be created"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for AKS API server"
  type        = string
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version (optional; default latest)"
  type        = string
  default     = null
}

variable "node_count" {
  description = "Number of nodes in the default node pool"
  type        = number
  default     = 2
}

variable "vm_size" {
  description = "VM size for default node pool"
  type        = string
  default     = "Standard_D4s_v5"
}

variable "tags" {
  description = "Tags to apply to AKS and related resources"
  type        = map(string)
  default     = {}
}

variable "vnet_subnet_id" {
  description = "Subnet ID where AKS node pool will live"
  type        = string
}

variable "private_cluster_enabled" {
  description = "Whether to enable private cluster"
  type        = bool
  default     = false
}