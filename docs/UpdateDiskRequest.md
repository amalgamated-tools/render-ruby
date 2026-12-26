# RenderAPI::UpdateDiskRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **size_gb** | **Integer** |  | [optional] |
| **mount_path** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateDiskRequest.new(
  name: nil,
  size_gb: nil,
  mount_path: nil
)
```

