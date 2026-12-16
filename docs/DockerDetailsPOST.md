# RenderAPI::DockerDetailsPOST

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **docker_command** | **String** |  | [optional] |
| **docker_context** | **String** |  | [optional] |
| **dockerfile_path** | **String** | Defaults to \&quot;./Dockerfile\&quot; | [optional] |
| **registry_credential_id** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DockerDetailsPOST.new(
  docker_command: null,
  docker_context: null,
  dockerfile_path: null,
  registry_credential_id: null
)
```

