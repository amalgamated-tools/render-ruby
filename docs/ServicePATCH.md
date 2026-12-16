# RenderAPI::ServicePATCH

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  | [optional] |
| **auto_deploy** | [**AutoDeploy**](AutoDeploy.md) |  | [optional][default to &#39;yes&#39;] |
| **auto_deploy_trigger** | **String** | Controls autodeploy behavior.  - &#x60;commit&#x60;: Deploy each time a commit is pushed to the service&#39;s linked branch. - &#x60;checksPass&#x60;: Deploy each time a commit is pushed to the linked branch, but only after the commit&#39;s CI checks pass. - &#x60;off&#x60;: Disable autodeploys.  | [optional] |
| **repo** | **String** |  | [optional] |
| **branch** | **String** |  | [optional] |
| **image** | [**Image**](Image.md) |  | [optional] |
| **name** | **String** |  | [optional] |
| **build_filter** | [**BuildFilter**](BuildFilter.md) |  | [optional] |
| **root_dir** | **String** |  | [optional] |
| **service_details** | [**ServicePATCHServiceDetails**](ServicePATCHServiceDetails.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ServicePATCH.new(
  build_source_id: null,
  auto_deploy: null,
  auto_deploy_trigger: null,
  repo: null,
  branch: null,
  image: null,
  name: null,
  build_filter: null,
  root_dir: null,
  service_details: null
)
```

