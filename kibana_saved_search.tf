# [eCommerce] Orders - Saved Search
locals {
  saved_search = jsonencode({
      attributes = {
        columns = [
          "category",
          "taxful_total_price",
          "products.price",
          "products.product_name",
          "products.manufacturer",
          "sku"
        ]
        description = ""
        hits = 0
        kibanaSavedObjectMeta = {
          searchSourceJSON = jsonencode({
            highlightAll = true
            version = true
            query = {
              query = ""
              language = "kuery"
            }
            filter = []
            indexRefName = "kibanaSavedObjectMeta.searchSourceJSON.index"
          })
        }
        sort = [
          [
            "order_date",
            "desc"
          ]
        ]
        tabs = [
          {
            attributes = {
              columns = [
                "category",
                "taxful_total_price",
                "products.price",
                "products.product_name",
                "products.manufacturer",
                "sku"
              ]
              hits = 0
              kibanaSavedObjectMeta = {
                searchSourceJSON = jsonencode({
                  highlightAll = true
                  version = true
                  query = {
                    query = ""
                    language = "kuery"
                  }
                  filter = []
                  indexRefName = "kibanaSavedObjectMeta.searchSourceJSON.index"
                })
              }
              sort = [
                [
                  "order_date",
                  "desc"
                ]
              ]
              version = 1
            }
            id = "427953e2-186c-436e-8745-37dcbc0d0f7f"
            label = "Untitled"
          }
        ]
        title = "[eCommerce] Orders"
        version = 1
      }
      coreMigrationVersion = "8.8.0"
      created_at = "2026-03-13T03:00:21.795Z"
      created_by = "u_1442205869_cloud"
      id = "3ba638e0-b894-11e8-a6d9-e546fe2bba5f"
      managed = false
      references = [
        {
          id = "ff959d40-b880-11e8-a6d9-e546fe2bba5f"
          name = "kibanaSavedObjectMeta.searchSourceJSON.index"
          type = "index-pattern"
        }
      ]
      type = "search"
      typeMigrationVersion = "10.9.0"
      updated_at = "2026-03-13T03:00:21.795Z"
      updated_by = "u_1442205869_cloud"
      version = "WzE3ODIyLDY1XQ=="
    })
}
