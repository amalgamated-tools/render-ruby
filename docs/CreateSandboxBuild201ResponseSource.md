# RenderAPI::CreateSandboxBuild201ResponseSource

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **repository** | **String** | The registry and repository path containing the source image. |  |
| **image** | **String** | The name of the source image. |  |
| **reference** | **String** | The tag or digest identifying the source image version. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandboxBuild201ResponseSource.new(
  repository: 'docker.io/library',
  image: 'python',
  reference: '3.13'
)
```

