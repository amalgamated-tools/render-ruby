# RenderAPI::LinkServicesToBuildSourceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_ids** | **Array&lt;String&gt;** | IDs of the services to link. You must be authorized to update each service.  |  |
| **deploy** | [**TriggerBuildSourceBuildRequestDeploy**](TriggerBuildSourceBuildRequestDeploy.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::LinkServicesToBuildSourceRequest.new(
  service_ids: null,
  deploy: null
)
```

