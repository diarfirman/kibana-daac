terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = "~> 0.11.0"
    }
  }
}

provider "elasticstack" {
  kibana {
    endpoints = [var.kibana_url]
    username = var.kibana_user
    password = var.kibana_password
  }
}

resource "elasticstack_kibana_import_saved_objects" "my_dashboard" {
  file_contents = file("${path.module}/dashboards/revenue_dashboard.ndjson")
  overwrite     = true
}