# RenderAPI::AuditLogActor

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | user, rest_api or system. Free text: see Scripts/workspace-quirks.py. |  |
| **email** | **String** | Email address of the actor (if applicable) | [optional] |
| **id** | **String** | Unique identifier of the actor (if applicable) | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::AuditLogActor.new(
  type: 'user',
  email: 'user@example.com',
  id: 'usr-123456789'
)
```

