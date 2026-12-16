# RenderAPI::RedisDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the Redis instance |  |
| **created_at** | **Time** | The creation time of the Redis instance |  |
| **updated_at** | **Time** | The last updated time of the Redis instance |  |
| **status** | [**DatabaseStatus**](DatabaseStatus.md) |  |  |
| **region** | [**Region**](Region.md) |  | [default to &#39;oregon&#39;] |
| **plan** | [**RedisPlan**](RedisPlan.md) |  |  |
| **name** | **String** | The name of the Redis instance |  |
| **owner** | [**Owner**](Owner.md) |  |  |
| **options** | [**RedisOptions**](RedisOptions.md) |  |  |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) | The IP allow list for the Redis instance |  |
| **environment_id** | **String** | The ID of the environment the Redis instance is associated with | [optional] |
| **version** | **String** | The version of Redis |  |
| **maintenance** | [**KeyValueDetailMaintenance**](KeyValueDetailMaintenance.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RedisDetail.new(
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

