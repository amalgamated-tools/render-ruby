# RenderAPI::CreateWorkflowRequestBuildConfig

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **branch** | **String** | The branch to use for the build, if applicable. | [optional] |
| **build_command** | **String** | The command to run to build the workflow. Required for every runtime except docker, which builds from its Dockerfile. |  |
| **repo** | **String** | The repository URL to use for the build. Cannot be blank. |  |
| **root_dir** | **String** | The root directory of the repository to use for the build, if applicable. | [optional] |
| **runtime** | **String** | The runtime environment for the workflow (e.g., node, python, etc.). |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateWorkflowRequestBuildConfig.new(
  branch: null,
  build_command: null,
  repo: null,
  root_dir: null,
  runtime: null
)
```

