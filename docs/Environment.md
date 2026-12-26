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
  id: nil,
  name: nil,
  project_id: nil,
  databases_ids: nil,
  ip_allow_list: nil,
  redis_ids: nil,
  service_ids: nil,
  env_group_ids: nil,
  protected_status: nil,
  network_isolation_enabled: nil
)
```

