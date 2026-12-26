# RenderAPI::EnvironmentPOSTInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **project_id** | **String** |  |  |
| **protected_status** | [**ProtectedStatus**](ProtectedStatus.md) |  | [optional] |
| **network_isolation_enabled** | **Boolean** | Indicates whether network connections across environments are allowed. | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) | IP allow list for this environment. Available to Enterprise and Scale workspaces. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::EnvironmentPOSTInput.new(
  name: nil,
  project_id: nil,
  protected_status: nil,
  network_isolation_enabled: nil,
  ip_allow_list: nil
)
```

