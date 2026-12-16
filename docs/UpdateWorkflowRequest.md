# RenderAPI::UpdateWorkflowRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **build_config** | [**UpdateWorkflowRequestBuildConfig**](UpdateWorkflowRequestBuildConfig.md) |  | [optional] |
| **run_command** | **String** | The command to run the workflow. Cannot be blank. | [optional] |
| **auto_deploy_trigger** | **String** | Controls autodeploy behavior. \&quot;commit\&quot; deploys when a commit is pushed to the branch. \&quot;checksPass\&quot; waits for CI checks to pass before deploying. \&quot;off\&quot; disables autodeploy. | [optional][default to &#39;commit&#39;] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateWorkflowRequest.new(
  name: null,
  build_config: null,
  run_command: null,
  auto_deploy_trigger: null
)
```

