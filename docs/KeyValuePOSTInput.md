# RenderAPI::KeyValuePOSTInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The name of the Key Value instance |  |
| **owner_id** | **String** | The ID of the owner of the Key Value instance |  |
| **plan** | [**KeyValuePlan**](KeyValuePlan.md) |  |  |
| **region** | [**Region**](Region.md) |  | [optional][default to &#39;oregon&#39;] |
| **environment_id** | **String** |  | [optional] |
| **maxmemory_policy** | [**MaxmemoryPolicy**](MaxmemoryPolicy.md) |  | [optional] |
| **persistence_mode** | [**PersistenceMode**](PersistenceMode.md) |  | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::KeyValuePOSTInput.new(
  name: nil,
  owner_id: nil,
  plan: nil,
  region: nil,
  environment_id: nil,
  maxmemory_policy: nil,
  persistence_mode: nil,
  ip_allow_list: nil
)
```

