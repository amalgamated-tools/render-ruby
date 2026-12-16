# RenderAPI::CreateWorkflow201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **owner_id** | **String** |  |  |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **build_config** | [**CreateWorkflowRequestBuildConfig**](CreateWorkflowRequestBuildConfig.md) |  |  |
| **run_command** | **String** | Command to run the workflow. |  |
| **region** | **String** | Defaults to \&quot;oregon\&quot; | [default to &#39;oregon&#39;] |
| **environment_id** | **String** |  | [optional] |
| **slug** | **String** |  | [optional] |
| **auto_deploy_trigger** | **String** | Controls autodeploy behavior. \&quot;commit\&quot; deploys when a commit is pushed to the branch. \&quot;checksPass\&quot; waits for CI checks to pass before deploying. \&quot;off\&quot; disables autodeploy. | [optional][default to &#39;commit&#39;] |
| **default_version_id** | **String** | ID of the workflow version that new task runs use by default. Omitted until a version has been registered. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateWorkflow201Response.new(
  id: null,
  name: null,
  owner_id: null,
  created_at: null,
  updated_at: null,
  build_config: null,
  run_command: null,
  region: null,
  environment_id: null,
  slug: null,
  auto_deploy_trigger: null,
  default_version_id: null
)
```

