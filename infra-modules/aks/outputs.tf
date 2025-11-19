output "name" {
  value = azurerm_kubernetes_cluster.this.name
}

output "kube_config_raw" {
  value     = azurerm_kubernetes_cluster.this.kube_config_raw
  sensitive = true
}

output "id" {
  value = azurerm_kubernetes_cluster.this.id
}

output "kube_admin_host" {
  description = "AKS admin kube host"
  value       = azurerm_kubernetes_cluster.this.kube_admin_config[0].host
}

output "kube_admin_client_certificate" {
  description = "AKS admin kube client certificate (base64)"
  value       = azurerm_kubernetes_cluster.this.kube_admin_config[0].client_certificate
  sensitive   = true
}

output "kube_admin_client_key" {
  description = "AKS admin kube client key (base64)"
  value       = azurerm_kubernetes_cluster.this.kube_admin_config[0].client_key
  sensitive   = true
}

output "kube_admin_cluster_ca_certificate" {
  description = "AKS admin kube CA cert (base64)"
  value       = azurerm_kubernetes_cluster.this.kube_admin_config[0].cluster_ca_certificate
  sensitive   = true
}