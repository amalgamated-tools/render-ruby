# RenderAPI::ListMaintenance200ResponseInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **type** | **String** |  |  |
| **scheduled_at** | **Time** |  |  |
| **pending_maintenance_by** | **Time** | If present, the maintenance run cannot be scheduled for later than this date-time. | [optional] |
| **state** | **String** | scheduled, in_progress, user_fix_required, cancelled, succeeded or failed. Free text: see Scripts/maintenance-quirks.py. |  |
| **resource_id** | **String** | The Id of a resource that can undergo maintenance (Id of a service, a Postgres instance, or a Redis instance) |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListMaintenance200ResponseInner.new(
  id: mrn-cph1rs3idesc73a2b2mg,
  type: null,
  scheduled_at: null,
  pending_maintenance_by: null,
  state: null,
  resource_id: null
)
```

