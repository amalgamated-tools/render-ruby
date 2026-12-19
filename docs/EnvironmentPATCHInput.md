# RenderAPI::EnvironmentPATCHInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **network_isolation_enabled** | **Boolean** | Indicates whether network connections across environments are allowed. | [optional] |
| **protected_status** | [**ProtectedStatus**](ProtectedStatus.md) |  | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) | IP allow list for this environment. Available to Enterprise and Scale workspaces. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::EnvironmentPATCHInput.new(
  name: null,
  network_isolation_enabled: null,
  protected_status: null,
  ip_allow_list: null
)
```

