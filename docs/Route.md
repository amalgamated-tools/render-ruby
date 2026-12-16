# RenderAPI::Route

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **type** | [**RouteType**](RouteType.md) |  |  |
| **source** | **String** |  |  |
| **destination** | **String** |  |  |
| **priority** | **Integer** | Redirect and Rewrite Rules are applied in priority order starting at 0 |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Route.new(
  id: null,
  type: null,
  source: null,
  destination: null,
  priority: null
)
```

