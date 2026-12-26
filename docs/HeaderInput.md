# RenderAPI::HeaderInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | The request path to add the header to. Wildcards will cause headers to be applied to all matching paths. |  |
| **name** | **String** | Header name |  |
| **value** | **String** | Header value |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::HeaderInput.new(
  path: '/static/*',
  name: 'Cache-Control',
  value: 'public, max-age=604800'
)
```

