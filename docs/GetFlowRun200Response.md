# RenderAPI::GetFlowRun200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **flow_id** | **String** |  |  |
| **status** | **String** | The status of a flow run. |  |
| **started_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |
| **input** | **Object** | Input data for a flow. Can be either an array (for positional arguments) or an object (for named parameters). |  |
| **results** | **Array&lt;Object&gt;** |  |  |
| **error** | **String** | Error message if the flow run failed. | [optional] |
| **error_details** | [**GetFlowRun200ResponseErrorDetails**](GetFlowRun200ResponseErrorDetails.md) |  | [optional] |
| **attempts** | [**Array&lt;GetFlowRun200ResponseAttemptsInner&gt;**](GetFlowRun200ResponseAttemptsInner.md) | The flow run&#39;s attempts. A flow run gets a new attempt when it resumes after its process is interrupted; it replays completed steps instead of rerunning them. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetFlowRun200Response.new(
  id: frn-d0hp8fs9c44c73a6f1qg,
  flow_id: flw-d0hp8fs9c44c73a6f1qg,
  status: null,
  started_at: null,
  completed_at: null,
  input: null,
  results: null,
  error: null,
  error_details: null,
  attempts: null
)
```

