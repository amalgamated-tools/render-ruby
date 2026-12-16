# RenderAPI::GetOwnerMetricsStream200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the owner |  |
| **provider** | **String** | Free text: see Scripts/stream-quirks.py. |  |
| **url** | **String** | The endpoint URL to stream metrics to |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetOwnerMetricsStream200Response.new(
  owner_id: null,
  provider: null,
  url: null
)
```

