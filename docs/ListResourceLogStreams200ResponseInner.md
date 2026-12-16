# RenderAPI::ListResourceLogStreams200ResponseInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **resource_id** | **String** | The ID of the resource. | [optional] |
| **endpoint** | **String** | The endpoint to stream logs to. Must be present if setting is send. Cannot be present if setting is drop. | [optional] |
| **setting** | **String** | Free text: see Scripts/stream-quirks.py. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListResourceLogStreams200ResponseInner.new(
  resource_id: null,
  endpoint: null,
  setting: null
)
```

