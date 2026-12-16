# RenderAPI::ExposeSandboxPort409Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  |  |
| **code** | **String** | A stable, machine-readable identifier present on specific errors that clients can handle specially. Each endpoint documents the codes it can return. The errorCode schema lists the full vocabulary of codes. |  |
| **limit** | **Integer** | Maximum number of distinct exposed ports. |  |
| **usage** | **Integer** | Number of ports already exposed. |  |
| **id** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ExposeSandboxPort409Response.new(
  message: null,
  code: null,
  limit: null,
  usage: null,
  id: null
)
```

