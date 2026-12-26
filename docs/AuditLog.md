# RenderAPI::AuditLog

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Unique identifier for the audit log entry |  |
| **timestamp** | **Time** | When the event occurred (ISO 8601 format) |  |
| **event** | **String** | The type of event, such as CreateServerEvent. Free text: see Scripts/workspace-quirks.py. |  |
| **status** | **String** | success or error. Free text: see Scripts/workspace-quirks.py. |  |
| **actor** | [**AuditLogActor**](AuditLogActor.md) |  |  |
| **metadata** | **Hash&lt;String, String&gt;** | Additional context information about the event |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::AuditLog.new(
  id: 'aud-123456789',
  timestamp: Time.parse('2023-10-01T12:00Z'),
  event: 'CreateServerEvent',
  status: 'success',
  actor: nil,
  metadata: { 'service' => 'srv-123456789', 'field' => 'env_vars' }
)
```

