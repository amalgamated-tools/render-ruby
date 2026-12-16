# RenderAPI::ServiceInstance

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **created_at** | **Time** |  |  |
| **status** | **String** | The instance&#39;s state. One of &#x60;PENDING&#x60;, &#x60;RUNNING&#x60;, &#x60;SUCCEEDED&#x60;, &#x60;FAILED&#x60; or &#x60;UNKNOWN&#x60;. | [optional] |
| **ready** | **Boolean** | Whether the instance is passing its readiness checks. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ServiceInstance.new(
  id: null,
  created_at: null,
  status: RUNNING,
  ready: null
)
```

