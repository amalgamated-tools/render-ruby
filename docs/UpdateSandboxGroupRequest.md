# RenderAPI::UpdateSandboxGroupRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **concurrency_limit** | **Integer** | The maximum number of active sandboxes allowed in this group. Must be at least 1. Render caps this value at the workspace&#39;s limit and returns the effective limit. Lowering the limit does not stop existing sandboxes.  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateSandboxGroupRequest.new(
  concurrency_limit: 10
)
```

