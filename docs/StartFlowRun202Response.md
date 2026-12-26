# RenderAPI::StartFlowRun202Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **flow_id** | **String** |  |  |
| **status** | **String** | The status of a flow run. |  |
| **started_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::StartFlowRun202Response.new(
  id: 'frn-d0hp8fs9c44c73a6f1qg',
  flow_id: 'flw-d0hp8fs9c44c73a6f1qg',
  status: nil,
  started_at: nil,
  completed_at: nil
)
```

