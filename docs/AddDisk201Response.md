# RenderAPI::AddDisk201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **size_gb** | **Integer** |  |  |
| **mount_path** | **String** |  |  |
| **service_id** | **String** |  | [optional] |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::AddDisk201Response.new(
  id: 'dsk-cph1rs3idesc73a2b2mg',
  name: nil,
  size_gb: nil,
  mount_path: nil,
  service_id: nil,
  created_at: nil,
  updated_at: nil
)
```

