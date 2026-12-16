# RenderAPI::CreateTask202ResponseAttemptsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_run_id** | **String** | The ID of the task run this attempt belongs to. | [optional] |
| **attempt** | **Integer** | The 0-indexed attempt number. |  |
| **status** | **String** |  |  |
| **enqueued_at** | **Time** |  | [optional] |
| **started_at** | **Time** |  |  |
| **completed_at** | **Time** |  | [optional] |
| **error** | **String** | Error message if the task attempt failed. | [optional] |
| **results** | **Array&lt;Object&gt;** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateTask202ResponseAttemptsInner.new(
  task_run_id: null,
  attempt: null,
  status: null,
  enqueued_at: null,
  started_at: null,
  completed_at: null,
  error: null,
  results: null
)
```

