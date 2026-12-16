# RenderAPI::DedicatedIP

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Unique identifier for this dedicated IP set. |  |
| **name** | **String** | Descriptive name for this dedicated IP set. |  |
| **description** | **String** | Free-form description for this dedicated IP set. |  |
| **owner_id** | **String** | The ID of the workspace that owns this dedicated IP set. |  |
| **region** | **String** | Free text: see Scripts/registry-ip-quirks.py. |  |
| **environment_ids** | **Array&lt;String&gt;** | Environments this dedicated IP set applies to. If empty, it applies to all services in the workspace within its region.  |  |
| **ips** | **Array&lt;String&gt;** | The IPv4 addresses assigned to this dedicated IP set.  |  |
| **status** | **String** | Free text: see Scripts/registry-ip-quirks.py. |  |
| **created_at** | **Time** | Time the dedicated IP set was created. |  |
| **updated_at** | **Time** | Time the dedicated IP set was last updated. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DedicatedIP.new(
  id: null,
  name: null,
  description: null,
  owner_id: null,
  region: null,
  environment_ids: null,
  ips: null,
  status: null,
  created_at: null,
  updated_at: null
)
```

