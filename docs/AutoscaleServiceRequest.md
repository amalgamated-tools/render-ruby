# RenderAPI::AutoscaleServiceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** |  | [default to false] |
| **min** | **Integer** | The minimum number of instances for the service |  |
| **max** | **Integer** | The maximum number of instances for the service |  |
| **criteria** | [**AutoscaleServiceRequestCriteria**](AutoscaleServiceRequestCriteria.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::AutoscaleServiceRequest.new(
  enabled: null,
  min: null,
  max: null,
  criteria: null
)
```

