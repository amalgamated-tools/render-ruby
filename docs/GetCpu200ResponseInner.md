# RenderAPI::GetCpu200ResponseInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **labels** | [**Array&lt;GetCpu200ResponseInnerLabelsInner&gt;**](GetCpu200ResponseInnerLabelsInner.md) | List of labels describing the time series |  |
| **values** | [**Array&lt;GetCpu200ResponseInnerValuesInner&gt;**](GetCpu200ResponseInnerValuesInner.md) | The values of the time series |  |
| **unit** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetCpu200ResponseInner.new(
  labels: nil,
  values: nil,
  unit: 'GB'
)
```

