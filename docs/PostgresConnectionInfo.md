# RenderAPI::PostgresConnectionInfo

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **password** | **String** |  |  |
| **internal_connection_string** | **String** |  |  |
| **external_connection_string** | **String** |  |  |
| **internal_connection_pool_string** | **String** |  | [optional] |
| **external_connection_pool_string** | **String** |  | [optional] |
| **psql_command** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PostgresConnectionInfo.new(
  password: nil,
  internal_connection_string: nil,
  external_connection_string: nil,
  internal_connection_pool_string: nil,
  external_connection_pool_string: nil,
  psql_command: nil
)
```

