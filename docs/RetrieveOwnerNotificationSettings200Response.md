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
  owner_id: nil,
  slack_enabled: nil,
  email_enabled: nil,
  preview_notifications_enabled: nil,
  notifications_to_send: nil
)
```

