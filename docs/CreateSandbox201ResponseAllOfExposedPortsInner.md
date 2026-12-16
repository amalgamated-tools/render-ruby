# RenderAPI::CreateSandbox201ResponseAllOfExposedPortsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **protocol** | **String** | The transport protocol. Only TCP is supported. |  |
| **port** | **Integer** |  |  |
| **url** | **String** | The HTTPS URL for the exposed port. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandbox201ResponseAllOfExposedPortsInner.new(
  protocol: null,
  port: null,
  url: null
)
```

