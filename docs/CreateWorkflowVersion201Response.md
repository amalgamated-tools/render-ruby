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
  id: null,
  workflow_id: null,
  name: null,
  commit_id: null,
  created_at: null,
  status: null
)
```

