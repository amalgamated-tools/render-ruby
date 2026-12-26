# RenderAPI::DeliverFlowRunSignal201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_run_id** | **String** |  |  |
| **channel_name** | **String** |  |  |
| **id** | **String** | The ID of the delivered signal. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DeliverFlowRunSignal201Response.new(
  flow_run_id: 'frn-d0hp8fs9c44c73a6f1qg',
  channel_name: 'approval',
  id: '019a7c1e-6f2b-7c3d-9a41-2f6c8e0b5d17'
)
```

