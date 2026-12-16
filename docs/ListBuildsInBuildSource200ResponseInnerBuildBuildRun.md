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
  id: null,
  status: null,
  build_started_at: null,
  build_finished_at: null,
  runtime: null,
  commit_id: null,
  commit_url: null
)
```

