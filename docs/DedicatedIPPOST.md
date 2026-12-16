# RenderAPI::DedicatedIPPOST

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name for the dedicated IP set. |  |
| **description** | **String** | Free-form description for the dedicated IP set. | [optional] |
| **owner_id** | **String** | The ID of the workspace that will own this dedicated IP set. |  |
| **region** | [**Region**](Region.md) |  | [default to &#39;oregon&#39;] |
| **environment_ids** | **Array&lt;String&gt;** | Environments to scope the dedicated IP set to. If omitted or empty, it applies to all services in the workspace within its region.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DedicatedIPPOST.new(
  name: null,
  description: null,
  owner_id: null,
  region: null,
  environment_ids: null
)
```

