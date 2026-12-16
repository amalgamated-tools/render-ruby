# RenderAPI::UpdateBuildSourceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **git** | [**UpdateBuildSourceRequestGit**](UpdateBuildSourceRequestGit.md) |  | [optional] |
| **image** | [**UpdateBuildSourceRequestImage**](UpdateBuildSourceRequestImage.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateBuildSourceRequest.new(
  name: null,
  git: null,
  image: null
)
```

