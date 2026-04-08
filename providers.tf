provider "jamfpro" {
  jamfpro_instance_fqdn      = local.jamfpro_instance_fqdn
  auth_method                = "oauth2"
  client_id                  = var.jamfpro_client_id
  client_secret              = var.jamfpro_client_secret
  hide_sensitive_data        = true
  jamfpro_load_balancer_lock = var.jamfpro_load_balancer_lock
}
