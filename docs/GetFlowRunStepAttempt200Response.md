# RenderAPI::GetFlowRunStepAttempt200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **attempt** | **Integer** |  |  |
| **flow_attempt** | **Integer** |  |  |
| **started_at** | **Time** |  |  |
| **completed_at** | **Time** |  |  |
| **retry_at** | **Time** |  | [optional] |
| **error** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetFlowRunStepAttempt200Response.new(
  attempt: nil,
  flow_attempt: nil,
  started_at: nil,
  completed_at: nil,
  retry_at: nil,
  error: nil
)
```

