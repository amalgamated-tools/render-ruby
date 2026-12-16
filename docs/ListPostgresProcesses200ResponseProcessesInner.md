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
  pid: null,
  database_name: null,
  username: null,
  application_name: null,
  client_addr: null,
  backend_start: null,
  query_start: null,
  state: null,
  wait_event: null,
  wait_event_type: null,
  query: null,
  duration: null,
  is_leader: null
)
```

