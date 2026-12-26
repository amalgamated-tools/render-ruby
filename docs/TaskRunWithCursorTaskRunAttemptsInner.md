# RenderAPI::TaskRunWithCursorTaskRunAttemptsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_run_id** | **String** | The ID of the task run this attempt belongs to. | [optional] |
| **attempt** | **Integer** | The 0-indexed attempt number. |  |
| **status** | **String** |  |  |
| **enqueued_at** | **Time** |  | [optional] |
| **started_at** | **Time** |  |  |
| **completed_at** | **Time** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::TaskRunWithCursorTaskRunAttemptsInner.new(
  task_run_id: nil,
  attempt: nil,
  status: nil,
  enqueued_at: nil,
  started_at: nil,
  completed_at: nil
)
```

