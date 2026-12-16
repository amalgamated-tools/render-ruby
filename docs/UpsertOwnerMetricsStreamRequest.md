# RenderAPI::UpsertOwnerMetricsStreamRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **provider** | **String** | Provider to send metrics to | [optional] |
| **url** | **String** | The endpoint URL to stream metrics to | [optional] |
| **token** | **String** | Authentication token for the metrics stream | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpsertOwnerMetricsStreamRequest.new(
  provider: null,
  url: null,
  token: null
)
```

