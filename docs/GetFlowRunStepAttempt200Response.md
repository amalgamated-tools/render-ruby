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
  attempt: null,
  flow_attempt: null,
  started_at: null,
  completed_at: null,
  retry_at: null,
  error: null
)
```

