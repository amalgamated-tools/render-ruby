# RenderAPI::Error

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **code** | **String** | A stable, machine-readable identifier present on specific errors that clients can handle specially. Each endpoint documents the codes it can return. The errorCode schema lists the full vocabulary of codes. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Error.new(
  id: null,
  message: null,
  code: null
)
```

