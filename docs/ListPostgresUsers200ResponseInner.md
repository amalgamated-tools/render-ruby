# RenderAPI::ListPostgresUsers200ResponseInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **username** | **String** |  | [optional] |
| **default** | **Boolean** |  | [optional] |
| **created_at** | **String** |  | [optional] |
| **open_connections** | **Integer** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListPostgresUsers200ResponseInner.new(
  username: nil,
  default: nil,
  created_at: nil,
  open_connections: nil
)
```

