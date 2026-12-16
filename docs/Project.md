# RenderAPI::Project

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the project |  |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **name** | **String** | The name of the project |  |
| **owner** | [**Owner**](Owner.md) |  |  |
| **environment_ids** | **Array&lt;String&gt;** | The environments associated with the project |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Project.new(
  id: null,
  created_at: null,
  updated_at: null,
  name: null,
  owner: null,
  environment_ids: null
)
```

