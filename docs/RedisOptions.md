# RenderAPI::RedisOptions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **maxmemory_policy** | **String** |  | [optional] |
| **persistence_mode** | [**PersistenceMode**](PersistenceMode.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RedisOptions.new(
  maxmemory_policy: nil,
  persistence_mode: nil
)
```

