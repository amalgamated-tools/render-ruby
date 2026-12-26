# RenderAPI::TeamMember

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **user_id** | **String** |  |  |
| **name** | **String** |  |  |
| **email** | **String** |  |  |
| **status** | **String** | active or inactive. Free text: see Scripts/workspace-quirks.py. |  |
| **role** | **String** | ADMIN, DEVELOPER, WORKSPACE_CONTRIBUTOR, WORKSPACE_BILLING or WORKSPACE_VIEWER. Free text: see Scripts/workspace-quirks.py. |  |
| **mfa_enabled** | **Boolean** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::TeamMember.new(
  user_id: nil,
  name: nil,
  email: nil,
  status: nil,
  role: nil,
  mfa_enabled: nil
)
```

