# RenderAPI::ServiceDisk

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **mount_path** | **String** |  |  |
| **size_gb** | **Integer** | Defaults to 1 | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ServiceDisk.new(
  name: null,
  mount_path: null,
  size_gb: null
)
```

