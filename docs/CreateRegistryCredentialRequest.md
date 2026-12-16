# RenderAPI::CreateRegistryCredentialRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **registry** | [**RegistryCredentialRegistry**](RegistryCredentialRegistry.md) |  |  |
| **name** | **String** |  |  |
| **username** | **String** |  |  |
| **auth_token** | **String** |  |  |
| **owner_id** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateRegistryCredentialRequest.new(
  registry: null,
  name: null,
  username: null,
  auth_token: null,
  owner_id: null
)
```

