# RenderAPI::KeyValueDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the Key Value instance |  |
| **created_at** | **Time** | The creation time of the Key Value instance |  |
| **updated_at** | **Time** | The last updated time of the Key Value instance |  |
| **status** | [**DatabaseStatus**](DatabaseStatus.md) |  |  |
| **region** | [**Region**](Region.md) |  | [default to &#39;oregon&#39;] |
| **plan** | [**KeyValuePlan**](KeyValuePlan.md) |  |  |
| **name** | **String** | The name of the Key Value instance |  |
| **owner** | [**Owner**](Owner.md) |  |  |
| **options** | [**KeyValueOptions**](KeyValueOptions.md) |  |  |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) | The IP allow list for the Key Value instance | [optional] |
| **environment_id** | **String** | The ID of the environment the Key Value instance is associated with | [optional] |
| **version** | **String** | The version of Key Value |  |
| **maintenance** | [**KeyValueDetailMaintenance**](KeyValueDetailMaintenance.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::KeyValueDetail.new(
  id: null,
  created_at: null,
  updated_at: null,
  status: null,
  region: null,
  plan: null,
  name: null,
  owner: null,
  options: null,
  ip_allow_list: null,
  environment_id: null,
  version: null,
  maintenance: null
)
```

