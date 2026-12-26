# RenderAPI::CronJobRun

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the run |  |
| **status** | **String** |  |  |
| **started_at** | **Time** |  | [optional] |
| **finished_at** | **Time** |  | [optional] |
| **triggered_by** | **String** | user who triggered the cron job run | [optional] |
| **canceled_by** | **String** | user who canceled the cron job run | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CronJobRun.new(
  id: nil,
  status: nil,
  started_at: Time.parse('2021-07-15T07:20:05.777035-07:00'),
  finished_at: Time.parse('2021-07-15T07:20:05.777035-07:00'),
  triggered_by: nil,
  canceled_by: nil
)
```

