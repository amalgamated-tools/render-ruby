# RenderAPI::CreateWebhookRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the owner (team or personal user) whose resources should be returned |  |
| **url** | **String** |  |  |
| **name** | **String** |  |  |
| **enabled** | **Boolean** |  |  |
| **event_filter** | **Array&lt;String&gt;** | The event types that will trigger the webhook. An empty list means all event types will trigger the webhook. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateWebhookRequest.new(
  owner_id: null,
  url: null,
  name: null,
  enabled: null,
  event_filter: null
)
```

