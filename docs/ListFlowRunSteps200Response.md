# RenderAPI::ListFlowRunSteps200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **steps** | [**Array&lt;ListFlowRunSteps200ResponseStepsInner&gt;**](ListFlowRunSteps200ResponseStepsInner.md) |  |  |
| **cursor** | **String** | Pass as the &#x60;cursor&#x60; query parameter to fetch the next page. Absent on the last page. | [optional] |
| **has_more** | **Boolean** | Whether another page of steps follows this one. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListFlowRunSteps200Response.new(
  steps: null,
  cursor: null,
  has_more: null
)
```

