# RenderAPI::RoutePatch

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **priority** | **Integer** | Redirect and Rewrite Rules are applied in priority order starting at 0. Moves this route to the specified priority and adjusts other route priorities accordingly. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RoutePatch.new(
  priority: null
)
```

