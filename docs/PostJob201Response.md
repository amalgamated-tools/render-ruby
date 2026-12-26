# RenderAPI::PostJob201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **service_id** | **String** |  |  |
| **start_command** | **String** |  |  |
| **plan_id** | **String** |  |  |
| **status** | **String** | pending, running, succeeded, failed or canceled. Free text: see Scripts/freeform-job-status.py. | [optional] |
| **created_at** | **Time** |  |  |
| **started_at** | **Time** |  | [optional] |
| **finished_at** | **Time** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PostJob201Response.new(
  id: 'job-cph1rs3idesc73a2b2mg',
  service_id: 'srv-xxxxx',
  start_command: 'echo \'hello world\'',
  plan_id: 'plan-srv-004',
  status: nil,
  created_at: Time.parse('2021-07-15T07:20:05.777035-07:00'),
  started_at: Time.parse('2021-07-15T07:20:05.777035-07:00'),
  finished_at: Time.parse('2021-07-15T07:20:05.777035-07:00')
)
```

