# RenderAPI::RoutePut

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | [**RouteType**](RouteType.md) |  |  |
| **source** | **String** |  |  |
| **destination** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RoutePut.new(
  type: nil,
  source: '/:bar/foo',
  destination: '/foo/:bar'
)
```

