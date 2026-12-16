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
  password: null,
  internal_connection_string: null,
  external_connection_string: null,
  internal_connection_pool_string: null,
  external_connection_pool_string: null,
  psql_command: null
)
```

