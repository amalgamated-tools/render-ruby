# RenderAPI::RetrievePostgresRecoveryInfo200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **recovery_status** | **String** | AVAILABLE, BACKUP_NOT_READY or NOT_AVAILABLE. Free text: see Scripts/freeform-recovery-status.py. |  |
| **starts_at** | **Time** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrievePostgresRecoveryInfo200Response.new(
  recovery_status: null,
  starts_at: null
)
```

