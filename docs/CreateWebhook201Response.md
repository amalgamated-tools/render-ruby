# RenderAPI::CreateWebhook201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **url** | **String** |  |  |
| **name** | **String** |  |  |
| **secret** | **String** |  |  |
| **enabled** | **Boolean** |  |  |
| **event_filter** | **Array&lt;String&gt;** | The event types that will trigger the webhook. An empty list means all event types will trigger the webhook. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateWebhook201Response.new(
  id: whk-d04m9b1r0fns73ckp94f,
  url: null,
  name: null,
  secret: null,
  enabled: null,
  event_filter: null
)
```

