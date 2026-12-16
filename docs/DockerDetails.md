# RenderAPI::DockerDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **docker_command** | **String** |  |  |
| **docker_context** | **String** |  |  |
| **dockerfile_path** | **String** |  |  |
| **pre_deploy_command** | **String** |  | [optional] |
| **registry_credential** | [**RegistryCredential**](RegistryCredential.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DockerDetails.new(
  docker_command: null,
  docker_context: null,
  dockerfile_path: null,
  pre_deploy_command: null,
  registry_credential: null
)
```

