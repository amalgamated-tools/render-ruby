# RenderAPI::ValidateBlueprint200ResponseErrorsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | The path to the field with the error (e.g., &#x60;services[0].plan&#x60;) | [optional] |
| **error** | **String** | The error message |  |
| **line** | **Integer** | The line number in the YAML file (1-indexed) | [optional] |
| **column** | **Integer** | The column number in the YAML file (1-indexed) | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ValidateBlueprint200ResponseErrorsInner.new(
  path: null,
  error: null,
  line: null,
  column: null
)
```

