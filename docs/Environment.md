# RenderAPI::Environment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **project_id** | **String** |  |  |
| **databases_ids** | **Array&lt;String&gt;** |  |  |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **redis_ids** | **Array&lt;String&gt;** |  |  |
| **service_ids** | **Array&lt;String&gt;** |  |  |
| **env_group_ids** | **Array&lt;String&gt;** |  |  |
| **protected_status** | [**ProtectedStatus**](ProtectedStatus.md) |  |  |
| **network_isolation_enabled** | **Boolean** | Indicates whether network connections across environments are allowed. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Environment.new(
  id: null,
  name: null,
  project_id: null,
  databases_ids: null,
  ip_allow_list: null,
  redis_ids: null,
  service_ids: null,
  env_group_ids: null,
  protected_status: null,
  network_isolation_enabled: null
)
```

