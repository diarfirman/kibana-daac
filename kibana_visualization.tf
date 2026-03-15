# [eCommerce] Markdown - Visualization
locals {
  markdown_visualization = jsonencode({
      attributes = {
        description = ""
        kibanaSavedObjectMeta = {
          searchSourceJSON = jsonencode({
            query = {
              query = ""
              language = "kuery"
            }
            filter = []
          })
        }
        title = "[eCommerce] Markdown"
        uiStateJSON = jsonencode({})
        version = 1
        visState = jsonencode({
          title = "[eCommerce] Markdown"
          type = "markdown"
          params = {
            fontSize = 12
            openLinksInNewTab = false
            markdown = "## Sample eCommerce Data\nThis dashboard contains sample data for you to play with. You can view it, search it, and interact with the visualizations. For more information about Kibana, check our [docs](https://www.elastic.co/guide/en/kibana/current/index.html)."
          }
          aggs = []
        })
      }
      coreMigrationVersion = "8.8.0"
      created_at = "2026-03-13T03:00:21.795Z"
      created_by = "u_1442205869_cloud"
      id = "c00d1f90-f5ea-11eb-a78e-83aac3c38a60"
      managed = false
      references = []
      type = "visualization"
      typeMigrationVersion = "8.5.0"
      updated_at = "2026-03-13T03:00:21.795Z"
      updated_by = "u_1442205869_cloud"
      version = "WzE3ODI0LDY1XQ=="
    })
}
