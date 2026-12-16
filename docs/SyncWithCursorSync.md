# RenderAPI::SyncWithCursorSync

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **commit** | [**SyncWithCursorSyncCommit**](SyncWithCursorSyncCommit.md) |  |  |
| **started_at** | **Time** |  | [optional] |
| **completed_at** | **Time** |  | [optional] |
| **state** | **String** | Free text: see Scripts/blueprint-quirks.py. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::SyncWithCursorSync.new(
  id: exe-cph1rs3idesc73a2b2mg,
  commit: null,
  started_at: null,
  completed_at: null,
  state: null
)
```

