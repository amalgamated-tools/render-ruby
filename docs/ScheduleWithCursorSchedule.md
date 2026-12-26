# RenderAPI::ScheduleWithCursorSchedule

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **workflow_id** | **String** |  |  |
| **task_name** | **String** |  |  |
| **name** | **String** |  |  |
| **description** | **String** |  | [optional] |
| **cron_expression** | **String** | A standard five-field cron expression: minute, hour, day of month, month, and day of week. Evaluated in UTC. |  |
| **input** | **Object** | Input data for a task. Can be either an array (for positional arguments) or an object (for named parameters). |  |
| **next_run_at** | **Time** | When the schedule next runs. Absent if it has no future run. | [optional] |
| **last_dispatch_error** | **String** | Why the schedule most recently failed to start a run. | [optional] |
| **last_dispatch_error_at** | **Time** | When the schedule most recently failed to start a run. | [optional] |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ScheduleWithCursorSchedule.new(
  id: 'sch-d0hp8fs9c44c73a6f1qg',
  workflow_id: 'wfl-d0hp8fs9c44c73a6f1qg',
  task_name: 'nightly-ingest',
  name: 'Nightly ingest',
  description: nil,
  cron_expression: '23 1 * * *',
  input: nil,
  next_run_at: nil,
  last_dispatch_error: nil,
  last_dispatch_error_at: nil,
  created_at: nil,
  updated_at: nil
)
```

