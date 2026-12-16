# RenderAPI::RetrieveOwnerNotificationSettings200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** |  |  |
| **slack_enabled** | **Boolean** |  |  |
| **email_enabled** | **Boolean** |  |  |
| **preview_notifications_enabled** | **Boolean** |  |  |
| **notifications_to_send** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveOwnerNotificationSettings200Response.new(
  owner_id: null,
  slack_enabled: null,
  email_enabled: null,
  preview_notifications_enabled: null,
  notifications_to_send: null
)
```

