# RenderAPI::ListBuildsInBuildSource200ResponseInnerBuildBuildRun

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **status** | **String** | Free text: see Scripts/build-source-quirks.py. | [optional] |
| **build_started_at** | **Time** |  | [optional] |
| **build_finished_at** | **Time** |  | [optional] |
| **runtime** | **String** | Free text: see Scripts/build-source-quirks.py. | [optional] |
| **commit_id** | **String** |  | [optional] |
| **commit_url** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListBuildsInBuildSource200ResponseInnerBuildBuildRun.new(
  id: nil,
  status: nil,
  build_started_at: nil,
  build_finished_at: nil,
  runtime: nil,
  commit_id: nil,
  commit_url: nil
)
```

