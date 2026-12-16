# RenderAPI::EnvGroupMeta

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **owner_id** | **String** |  |  |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **service_links** | [**Array&lt;EnvGroupLink&gt;**](EnvGroupLink.md) | List of serviceIds linked to the envGroup |  |
| **environment_id** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::EnvGroupMeta.new(
  id: null,
  name: null,
  owner_id: null,
  created_at: null,
  updated_at: null,
  service_links: null,
  environment_id: null
)
```

