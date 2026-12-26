# RenderAPI::PatchOwnerNotificationSettingsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email_enabled** | **Boolean** |  | [optional] |
| **preview_notifications_enabled** | **Boolean** |  | [optional] |
| **notifications_to_send** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PatchOwnerNotificationSettingsRequest.new(
  email_enabled: nil,
  preview_notifications_enabled: nil,
  notifications_to_send: nil
)
```

