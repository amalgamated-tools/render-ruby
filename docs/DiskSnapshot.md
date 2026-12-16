# RenderAPI::DiskSnapshot

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **created_at** | **Time** |  | [optional] |
| **snapshot_key** | **String** |  | [optional] |
| **instance_id** | **String** | When a service with a disk is scaled, the instanceId is used to identify the instance that the disk is attached to. Each instance&#39;s disks get their own snapshots, and can be restored separately. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DiskSnapshot.new(
  created_at: null,
  snapshot_key: null,
  instance_id: null
)
```

