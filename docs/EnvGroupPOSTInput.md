# RenderAPI::EnvGroupPOSTInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **owner_id** | **String** |  |  |
| **env_vars** | [**Array&lt;UpdateEnvVarsForServiceRequestInner&gt;**](UpdateEnvVarsForServiceRequestInner.md) |  |  |
| **secret_files** | [**Array&lt;UpdateSecretFilesForServiceRequestInner&gt;**](UpdateSecretFilesForServiceRequestInner.md) |  | [optional] |
| **service_ids** | **Array&lt;String&gt;** |  | [optional] |
| **environment_id** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::EnvGroupPOSTInput.new(
  name: nil,
  owner_id: nil,
  env_vars: nil,
  secret_files: nil,
  service_ids: nil,
  environment_id: nil
)
```

