# RenderAPI::CreateWorkflowVersion201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **workflow_id** | **String** |  |  |
| **name** | **String** |  |  |
| **commit_id** | **String** | The full Git commit ID used to build this workflow version. Omitted for image-backed versions. | [optional] |
| **created_at** | **Time** |  |  |
| **status** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateWorkflowVersion201Response.new(
  id: nil,
  workflow_id: nil,
  name: nil,
  commit_id: nil,
  created_at: nil,
  status: nil
)
```

