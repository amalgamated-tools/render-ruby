# RenderAPI::GetFlowRunStep200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **failed_attempts** | [**Array&lt;GetFlowRunStep200ResponseFailedAttemptsInner&gt;**](GetFlowRunStep200ResponseFailedAttemptsInner.md) |  | [optional] |
| **seq** | **Integer** | The step&#39;s position in the flow run. Steps are numbered densely in the order the flow started them. |  |
| **step_key** | **String** | The SDK&#39;s key for the step. |  |
| **name** | **String** | The function, task or signal channel the step refers to. Omitted for steps that have none, such as sleeps. | [optional] |
| **type** | **String** | The kind of step. &#x60;inline&#x60; runs a function inside the flow&#39;s process and retries in place. &#x60;detached&#x60; runs a registered task as its own task run. &#x60;sleep&#x60; is a durable sleep. &#x60;signal&#x60; waits for a signal sent to the flow run. |  |
| **status** | **String** | &#x60;running&#x60; until the step records an outcome, then &#x60;succeeded&#x60; or &#x60;failed&#x60;. |  |
| **started_at** | **Time** |  |  |
| **completed_at** | **Time** |  | [optional] |
| **wake_at** | **Time** | For sleep steps, when the sleep ends. | [optional] |
| **child_task_run_id** | **String** | For detached steps, the ID of the task run the step started. | [optional] |
| **input** | **Object** | The step&#39;s input. For detached steps, the input of the child task run. | [optional] |
| **result** | **Object** | The step&#39;s result. Present only when the step succeeded; null when the step returned no value. | [optional] |
| **error** | **String** | Error message if the step failed. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetFlowRunStep200Response.new(
  failed_attempts: null,
  seq: null,
  step_key: null,
  name: null,
  type: null,
  status: null,
  started_at: null,
  completed_at: null,
  wake_at: null,
  child_task_run_id: trn-d0hp8fs9c44c73a6f1qg,
  input: null,
  result: null,
  error: null
)
```

