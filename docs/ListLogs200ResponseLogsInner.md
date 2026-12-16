# RenderAPI::ListLogs200ResponseLogsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | A unique ID of the log entry |  |
| **message** | **String** | The message of the log entry |  |
| **timestamp** | **Time** | The timestamp of the log entry |  |
| **labels** | [**Array&lt;ListLogs200ResponseLogsInnerLabelsInner&gt;**](ListLogs200ResponseLogsInnerLabelsInner.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListLogs200ResponseLogsInner.new(
  id: null,
  message: null,
  timestamp: null,
  labels: null
)
```

