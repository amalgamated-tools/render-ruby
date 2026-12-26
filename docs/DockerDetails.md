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
  docker_command: nil,
  docker_context: nil,
  dockerfile_path: nil,
  pre_deploy_command: nil,
  registry_credential: nil
)
```

