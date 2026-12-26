# RenderAPI::GetFlowRun200ResponseAttemptsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **attempt** | **Integer** | The 0-indexed attempt number. |  |
| **status** | **String** | The status of a flow run. |  |
| **started_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |
| **error** | **String** | Error message if the attempt failed. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetFlowRun200ResponseAttemptsInner.new(
  attempt: nil,
  status: nil,
  started_at: nil,
  completed_at: nil,
  error: nil
)
```

