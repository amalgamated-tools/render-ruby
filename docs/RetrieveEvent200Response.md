# RenderAPI::RetrieveEvent200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **timestamp** | **Time** |  |  |
| **service_id** | **String** |  |  |
| **type** | **String** |  |  |
| **details** | **Hash&lt;String, Object&gt;** | Type-specific details. Free-form: see Scripts/freeform-event-details.py. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveEvent200Response.new(
  id: evt-cph1rs3idesc73a2b2mg,
  timestamp: null,
  service_id: null,
  type: null,
  details: null
)
```

