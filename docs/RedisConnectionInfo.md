# RenderAPI::RedisConnectionInfo

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **internal_connection_string** | **String** | The connection string to use from within Render |  |
| **external_connection_string** | **String** | The connection string to use from outside Render |  |
| **redis_cli_command** | **String** | The Redis CLI command to connect to the Redis instance |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RedisConnectionInfo.new(
  internal_connection_string: null,
  external_connection_string: null,
  redis_cli_command: null
)
```

