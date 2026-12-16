# RenderAPI::UpdateResourceLogStreamRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **endpoint** | **String** | The endpoint to stream logs to. | [optional] |
| **token** | **String** | The optional token to authenticate the log stream. | [optional] |
| **setting** | **String** | Whether to send logs or drop them. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateResourceLogStreamRequest.new(
  endpoint: null,
  token: null,
  setting: null
)
```

