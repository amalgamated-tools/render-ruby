# RenderAPI::CreateWorkflowRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **owner_id** | **String** |  |  |
| **build_config** | [**CreateWorkflowRequestBuildConfig**](CreateWorkflowRequestBuildConfig.md) |  |  |
| **run_command** | **String** | The command to run the workflow. Cannot be blank. |  |
| **region** | **String** | Defaults to \&quot;oregon\&quot; | [default to &#39;oregon&#39;] |
| **auto_deploy_trigger** | **String** | Controls autodeploy behavior. \&quot;commit\&quot; deploys when a commit is pushed to the branch. \&quot;checksPass\&quot; waits for CI checks to pass before deploying. \&quot;off\&quot; disables autodeploy. | [optional][default to &#39;commit&#39;] |
| **env_vars** | [**Array&lt;UpdateEnvVarsForServiceRequestInner&gt;**](UpdateEnvVarsForServiceRequestInner.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateWorkflowRequest.new(
  name: null,
  owner_id: null,
  build_config: null,
  run_command: null,
  region: null,
  auto_deploy_trigger: null,
  env_vars: null
)
```

