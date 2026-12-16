# RenderAPI::EnvGroup

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **owner_id** | **String** |  |  |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **service_links** | [**Array&lt;EnvGroupLink&gt;**](EnvGroupLink.md) | List of serviceIds linked to the envGroup |  |
| **environment_id** | **String** |  | [optional] |
| **env_vars** | [**Array&lt;EnvVar&gt;**](EnvVar.md) | Omitted if the caller doesn&#39;t have the permission to read the environment group&#39;s secret values. | [optional] |
| **secret_files** | [**Array&lt;SecretFile&gt;**](SecretFile.md) | Omitted if the caller doesn&#39;t have the permission to read the environment group&#39;s secret values. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::EnvGroup.new(
  id: null,
  name: null,
  owner_id: null,
  created_at: null,
  updated_at: null,
  service_links: null,
  environment_id: null,
  env_vars: null,
  secret_files: null
)
```

