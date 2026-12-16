# RenderAPI::Deploy

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **build_id** | **String** | The ID of the build this deploy shipped. Only present for deploys of a build from a Build Source. | [optional] |
| **commit** | [**DeployCommit**](DeployCommit.md) |  | [optional] |
| **image** | [**DeployImage**](DeployImage.md) |  | [optional] |
| **status** | [**DeployStatus**](DeployStatus.md) |  | [optional] |
| **trigger** | **String** |  | [optional] |
| **started_at** | **Time** |  | [optional] |
| **finished_at** | **Time** |  | [optional] |
| **created_at** | **Time** |  | [optional] |
| **updated_at** | **Time** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Deploy.new(
  id: null,
  build_id: null,
  commit: null,
  image: null,
  status: null,
  trigger: null,
  started_at: null,
  finished_at: null,
  created_at: null,
  updated_at: null
)
```

