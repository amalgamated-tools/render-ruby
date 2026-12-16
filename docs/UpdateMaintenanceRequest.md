# RenderAPI::UpdateMaintenanceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **scheduled_at** | **Time** | The date-time at which the maintenance is scheduled to start. This must be before the pendingMaintenanceBy date-time. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateMaintenanceRequest.new(
  scheduled_at: null
)
```

