# RenderAPI::GetOwnerLogStream200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the owner. | [optional] |
| **endpoint** | **String** | The endpoint to stream logs to. | [optional] |
| **preview** | **String** | Free text: see Scripts/stream-quirks.py. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetOwnerLogStream200Response.new(
  owner_id: null,
  endpoint: null,
  preview: null
)
```

