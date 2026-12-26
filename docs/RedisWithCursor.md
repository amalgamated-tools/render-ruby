# RenderAPI::RedisWithCursor

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis** | [**Redis**](Redis.md) |  |  |
| **cursor** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RedisWithCursor.new(
  redis: nil,
  cursor: nil
)
```

