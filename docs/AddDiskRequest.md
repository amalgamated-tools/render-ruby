# RenderAPI::AddDiskRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **size_gb** | **Integer** |  |  |
| **mount_path** | **String** |  |  |
| **service_id** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::AddDiskRequest.new(
  name: nil,
  size_gb: nil,
  mount_path: nil,
  service_id: nil
)
```

