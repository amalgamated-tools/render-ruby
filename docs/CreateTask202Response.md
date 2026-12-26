# RenderAPI::CreateTask202Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **task_id** | **String** |  |  |
| **status** | **String** |  |  |
| **results** | **Array&lt;Object&gt;** |  | [optional] |
| **error** | **String** | Error message if the task run failed. | [optional] |
| **started_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |
| **input** | **Object** | Input data for a task. Can be either an array (for positional arguments) or an object (for named parameters). |  |
| **parent_task_run_id** | **String** |  |  |
| **parent_task_attempt** | **Integer** | The 0-indexed attempt of the parent task run that spawned this task run. Omitted for root task runs and for task runs created before this field was introduced. | [optional] |
| **root_task_run_id** | **String** |  |  |
| **retries** | **Integer** |  |  |
| **attempts** | [**Array&lt;CreateTask202ResponseAttemptsInner&gt;**](CreateTask202ResponseAttemptsInner.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateTask202Response.new(
  id: nil,
  task_id: nil,
  status: nil,
  results: nil,
  error: nil,
  started_at: nil,
  completed_at: nil,
  input: nil,
  parent_task_run_id: nil,
  parent_task_attempt: nil,
  root_task_run_id: nil,
  retries: nil,
  attempts: nil
)
```

