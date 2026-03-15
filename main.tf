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
    username  = var.kibana_user
    password  = var.kibana_password
  }
}

resource "elasticstack_kibana_import_saved_objects" "dashboards" {
  file_contents = join("\n", [
    local.saved_search,
    local.orders_by_country_map,
    local.markdown_visualization,
    local.revenue_dashboard,
  ])
  overwrite = true

  depends_on = [elasticstack_kibana_data_view.ecommerce]
}
