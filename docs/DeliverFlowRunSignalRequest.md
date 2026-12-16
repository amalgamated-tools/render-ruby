# RenderAPI::DeliverFlowRunSignalRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **payload** | **Object** | The JSON value the flow receives with the signal, up to 250 KB once whitespace is removed. Omit it, or send null, to deliver a signal with no value. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DeliverFlowRunSignalRequest.new(
  payload: null
)
```

