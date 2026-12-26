# RenderAPI::ListLogs200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **has_more** | **Boolean** | True if there are more logs to fetch |  |
| **next_start_time** | **Time** | The start time to use in the next query to fetch the next set of logs |  |
| **next_end_time** | **Time** | The end time to use in the next query to fetch the next set of logs |  |
| **logs** | [**Array&lt;ListLogs200ResponseLogsInner&gt;**](ListLogs200ResponseLogsInner.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListLogs200Response.new(
  has_more: nil,
  next_start_time: Time.parse('2021-07-15T07:20:05.777035-07:00'),
  next_end_time: Time.parse('2021-07-15T07:20:05.777035-07:00'),
  logs: nil
)
```

