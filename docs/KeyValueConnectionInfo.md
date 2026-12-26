# RenderAPI::KeyValueConnectionInfo

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **internal_connection_string** | **String** | The connection string to use from within Render |  |
| **external_connection_string** | **String** | The connection string to use from outside Render |  |
| **cli_command** | **String** | The CLI (redis-cli or valkey-cli) command to connect to the Key Value instance |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::KeyValueConnectionInfo.new(
  internal_connection_string: nil,
  external_connection_string: nil,
  cli_command: nil
)
```

