# RenderAPI::KeyValuePATCHInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The name of the Key Value instance | [optional] |
| **plan** | [**KeyValuePlan**](KeyValuePlan.md) |  | [optional] |
| **maxmemory_policy** | [**MaxmemoryPolicy**](MaxmemoryPolicy.md) |  | [optional] |
| **persistence_mode** | [**PersistenceMode**](PersistenceMode.md) |  | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::KeyValuePATCHInput.new(
  name: null,
  plan: null,
  maxmemory_policy: null,
  persistence_mode: null,
  ip_allow_list: null
)
```

