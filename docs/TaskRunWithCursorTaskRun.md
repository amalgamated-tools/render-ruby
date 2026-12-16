# RenderAPI::TaskRunWithCursorTaskRun

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **task_id** | **String** |  |  |
| **status** | **String** |  |  |
| **started_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |
| **parent_task_run_id** | **String** |  |  |
| **parent_task_attempt** | **Integer** | The 0-indexed attempt of the parent task run that spawned this task run. Omitted for root task runs and for task runs created before this field was introduced. | [optional] |
| **root_task_run_id** | **String** |  |  |
| **retries** | **Integer** |  |  |
| **attempts** | [**Array&lt;TaskRunWithCursorTaskRunAttemptsInner&gt;**](TaskRunWithCursorTaskRunAttemptsInner.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::TaskRunWithCursorTaskRun.new(
  id: null,
  task_id: null,
  status: null,
  started_at: null,
  completed_at: null,
  parent_task_run_id: null,
  parent_task_attempt: null,
  root_task_run_id: null,
  retries: null,
  attempts: null
)
```

