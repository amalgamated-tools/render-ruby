# RenderAPI::MaintenanceMode

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** |  |  |
| **uri** | **String** | The page to be served when [maintenance mode](https://render.com/docs/maintenance-mode) is enabled. When empty, the default maintenance mode page is served. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::MaintenanceMode.new(
  enabled: null,
  uri: null
)
```

