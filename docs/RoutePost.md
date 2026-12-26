# RenderAPI::RoutePost

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | [**RouteType**](RouteType.md) |  |  |
| **source** | **String** |  |  |
| **destination** | **String** |  |  |
| **priority** | **Integer** | Redirect and Rewrite Rules are applied in priority order starting at 0. Defaults to last in the priority list. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RoutePost.new(
  type: nil,
  source: '/:bar/foo',
  destination: '/foo/:bar',
  priority: nil
)
```

