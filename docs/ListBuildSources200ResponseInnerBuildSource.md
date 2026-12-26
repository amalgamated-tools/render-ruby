# RenderAPI::ListBuildSources200ResponseInnerBuildSource

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **owner_id** | **String** | ID of the workspace this build source belongs to. |  |
| **project_id** | **String** | ID of the project this build source is scoped to, if any. | [optional] |
| **git** | [**ListBuildSources200ResponseInnerBuildSourceGit**](ListBuildSources200ResponseInnerBuildSourceGit.md) |  | [optional] |
| **image** | [**ListBuildSources200ResponseInnerBuildSourceImage**](ListBuildSources200ResponseInnerBuildSourceImage.md) |  | [optional] |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **service_links** | [**Array&lt;ListBuildSources200ResponseInnerBuildSourceServiceLinksInner&gt;**](ListBuildSources200ResponseInnerBuildSourceServiceLinksInner.md) | Services currently linked to this build source, leaving out PR previews. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListBuildSources200ResponseInnerBuildSource.new(
  id: null,
  name: null,
  owner_id: null,
  project_id: null,
  git: null,
  image: null,
  created_at: null,
  updated_at: null,
  service_links: null
)
```

