# RenderAPI::UpdateWebhookRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **url** | **String** |  | [optional] |
| **enabled** | **Boolean** |  | [optional] |
| **event_filter** | **Array&lt;String&gt;** | The event types that will trigger the webhook. An empty list means all event types will trigger the webhook. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateWebhookRequest.new(
  name: null,
  url: null,
  enabled: null,
  event_filter: null
)
```

