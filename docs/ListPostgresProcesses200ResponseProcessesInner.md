# RenderAPI::ListPostgresProcesses200ResponseProcessesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pid** | **Integer** |  | [optional] |
| **database_name** | **String** |  | [optional] |
| **username** | **String** |  | [optional] |
| **application_name** | **String** |  | [optional] |
| **client_addr** | **String** |  | [optional] |
| **backend_start** | **Time** |  | [optional] |
| **query_start** | **Time** |  | [optional] |
| **state** | **String** |  | [optional] |
| **wait_event** | **String** |  | [optional] |
| **wait_event_type** | **String** |  | [optional] |
| **query** | **String** |  | [optional] |
| **duration** | **Float** | Duration of the query, in seconds. | [optional] |
| **is_leader** | **Boolean** | Whether this process is running against the primary instance of a highly available database. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListPostgresProcesses200ResponseProcessesInner.new(
  pid: nil,
  database_name: nil,
  username: nil,
  application_name: nil,
  client_addr: nil,
  backend_start: nil,
  query_start: nil,
  state: nil,
  wait_event: nil,
  wait_event_type: nil,
  query: nil,
  duration: nil,
  is_leader: nil
)
```

