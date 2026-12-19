# RenderAPI::ProjectPOSTEnvironmentInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **protected_status** | [**ProtectedStatus**](ProtectedStatus.md) |  | [optional] |
| **network_isolation_enabled** | **Boolean** | Indicates whether network connections across environments are allowed. | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) | IP allow list for this environment. Available to Enterprise and Scale workspaces. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ProjectPOSTEnvironmentInput.new(
  name: null,
  protected_status: null,
  network_isolation_enabled: null,
  ip_allow_list: null
)
```

