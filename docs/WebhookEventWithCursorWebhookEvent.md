# RenderAPI::WebhookEventWithCursorWebhookEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | the id of the webhook event |  |
| **event_id** | **String** | the id of the event that triggered the webhook |  |
| **event_type** | **String** | The type of the event delivered. Free text: see Scripts/webhook-quirks.py. |  |
| **sent_at** | **Time** |  |  |
| **status_code** | **Integer** |  | [optional] |
| **response_body** | **String** |  | [optional] |
| **error** | **String** | error is populated when an error occurs without a response such as a timeout | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::WebhookEventWithCursorWebhookEvent.new(
  id: nil,
  event_id: nil,
  event_type: nil,
  sent_at: nil,
  status_code: nil,
  response_body: nil,
  error: nil
)
```

