# RenderAPI::ExposeSandboxPort409ResponseAnyOf

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  |  |
| **code** | **String** |  |  |
| **limit** | **Integer** | Maximum number of distinct exposed ports. |  |
| **usage** | **Integer** | Number of ports already exposed. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ExposeSandboxPort409ResponseAnyOf.new(
  message: null,
  code: null,
  limit: null,
  usage: null
)
```

