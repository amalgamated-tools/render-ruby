# RenderAPI::KeyValueDetailMaintenance

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **type** | **String** |  |  |
| **scheduled_at** | **Time** |  |  |
| **pending_maintenance_by** | **Time** | If present, the maintenance run cannot be scheduled for later than this date-time. | [optional] |
| **state** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::KeyValueDetailMaintenance.new(
  id: 'mrn-cph1rs3idesc73a2b2mg',
  type: nil,
  scheduled_at: nil,
  pending_maintenance_by: nil,
  state: nil
)
```

