# RenderAPI::AutoscaleServiceRequestCriteriaCpu

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** |  | [default to false] |
| **percentage** | **Integer** | Determines when your service will be scaled. If the average resource utilization is significantly above/below the target, we will increase/decrease the number of instances.  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::AutoscaleServiceRequestCriteriaCpu.new(
  enabled: null,
  percentage: null
)
```

