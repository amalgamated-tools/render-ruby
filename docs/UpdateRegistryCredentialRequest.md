# RenderAPI::UpdateRegistryCredentialRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **registry** | [**RegistryCredentialRegistry**](RegistryCredentialRegistry.md) |  |  |
| **name** | **String** |  |  |
| **username** | **String** |  |  |
| **auth_token** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateRegistryCredentialRequest.new(
  registry: null,
  name: null,
  username: null,
  auth_token: null
)
```

