resource "elasticstack_kibana_data_view" "ecommerce" {
  data_view = {
    id   = "ff959d40-b880-11e8-a6d9-e546fe2bba5f"
    name = "Kibana Sample Data eCommerce"
    title           = "kibana_sample_data_ecommerce"
    time_field_name = "order_date"

    field_formats = {
      "taxful_total_price" = {
        id = "number"
        params = {
          pattern = "$0,0.[00]"
        }
      }
      "products.price" = {
        id = "number"
        params = {
          pattern = "$0,0.00"
        }
      }
      "taxless_total_price" = {
        id = "number"
        params = {
          pattern = "$0,0.00"
        }
      }
      "products.taxless_price" = {
        id = "number"
        params = {
          pattern = "$0,0.00"
        }
      }
      "products.taxful_price" = {
        id = "number"
        params = {
          pattern = "$0,0.00"
        }
      }
      "products.min_price" = {
        id = "number"
        params = {
          pattern = "$0,0.00"
        }
      }
      "products.base_unit_price" = {
        id = "number"
        params = {
          pattern = "$0,0.00"
        }
      }
      "products.base_price" = {
        id = "number"
        params = {
          pattern = "$0,0.00"
        }
      }
    }
  }
}
