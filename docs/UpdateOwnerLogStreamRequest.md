# RenderAPI::UpdateOwnerLogStreamRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **endpoint** | **String** | The endpoint to stream logs to. | [optional] |
| **token** | **String** | The optional token to authenticate the log stream. | [optional] |
| **preview** | **String** | Whether to send logs or drop them. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateOwnerLogStreamRequest.new(
  endpoint: null,
  token: null,
  preview: null
)
```

