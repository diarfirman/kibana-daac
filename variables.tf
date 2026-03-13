variable "kibana_url" {
  description = "https://elastic-id-demo.kb.asia-southeast1.gcp.elastic-cloud.com:443"
  type        = string
}

variable "kibana_user" {
  description = "Username Kibana"
  type        = string
  default     = "logenuser"
}

variable "kibana_password" {
  description = "Password Kibana"
  type        = string
  sensitive   = true		
}