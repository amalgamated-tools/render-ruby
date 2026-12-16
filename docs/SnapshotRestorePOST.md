# RenderAPI::SnapshotRestorePOST

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **snapshot_key** | **String** |  |  |
| **instance_id** | **String** | When a service with a disk is scaled, the instanceId is used to identify the instance that the disk is attached to. Each instance&#39;s disks get their own snapshots, and can be restored separately. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::SnapshotRestorePOST.new(
  snapshot_key: null,
  instance_id: null
)
```

