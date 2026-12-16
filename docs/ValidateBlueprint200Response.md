# RenderAPI::ValidateBlueprint200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **valid** | **Boolean** | If &#x60;true&#x60;, the Blueprint validated successfully. If &#x60;false&#x60;, at least one validation error occurred. |  |
| **errors** | [**Array&lt;ValidateBlueprint200ResponseErrorsInner&gt;**](ValidateBlueprint200ResponseErrorsInner.md) | A list of validation errors. Only present if &#x60;valid&#x60; is &#x60;false&#x60;. | [optional] |
| **plan** | [**ValidateBlueprint200ResponsePlan**](ValidateBlueprint200ResponsePlan.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ValidateBlueprint200Response.new(
  valid: null,
  errors: null,
  plan: null
)
```

