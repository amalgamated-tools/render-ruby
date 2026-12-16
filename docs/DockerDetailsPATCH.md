# RenderAPI::DockerDetailsPATCH

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **docker_command** | **String** |  | [optional] |
| **docker_context** | **String** |  | [optional] |
| **dockerfile_path** | **String** |  | [optional] |
| **registry_credential_id** | **String** | Optional reference to the registry credential for this build. Omit the field to leave the stored credential unchanged; send an empty string to clear it. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DockerDetailsPATCH.new(
  docker_command: null,
  docker_context: null,
  dockerfile_path: null,
  registry_credential_id: null
)
```

