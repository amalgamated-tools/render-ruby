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

RenderAPI::ExposeSandboxPort409Response.build(data)
```

