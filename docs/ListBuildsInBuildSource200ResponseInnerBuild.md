# RenderAPI::ListBuildsInBuildSource200ResponseInnerBuild

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **build_source_id** | **String** |  |  |
| **build_run** | [**ListBuildsInBuildSource200ResponseInnerBuildBuildRun**](ListBuildsInBuildSource200ResponseInnerBuildBuildRun.md) |  | [optional] |
| **image** | [**ListBuildsInBuildSource200ResponseInnerBuildImage**](ListBuildsInBuildSource200ResponseInnerBuildImage.md) |  | [optional] |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **assets_deleted_at** | **Time** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListBuildsInBuildSource200ResponseInnerBuild.new(
  id: nil,
  build_source_id: nil,
  build_run: nil,
  image: nil,
  created_at: nil,
  updated_at: nil,
  assets_deleted_at: nil
)
```

