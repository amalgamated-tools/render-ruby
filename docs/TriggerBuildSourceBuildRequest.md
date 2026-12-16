# RenderAPI::TriggerBuildSourceBuildRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **clear_cache** | **String** | If &#x60;clear&#x60;, Render clears the build source&#39;s build cache before building. This can be useful if you&#39;re experiencing issues with your build. | [optional][default to &#39;do_not_clear&#39;] |
| **commit_id** | **String** | The SHA (or Git ref) of a specific commit in the build source&#39;s repository to build. Defaults to the latest commit on the build source&#39;s branch.  Requires &#x60;deploy.serviceScope&#x60; to be &#x60;none&#x60; or &#x60;custom&#x60;.  If &#x60;commitId&#x60; is not the current &#x60;HEAD&#x60; of the build source&#39;s branch, autodeploy is turned off for each service that receives a deploy from this build.  | [optional] |
| **deploy** | [**TriggerBuildSourceBuildRequestDeploy**](TriggerBuildSourceBuildRequestDeploy.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::TriggerBuildSourceBuildRequest.new(
  clear_cache: null,
  commit_id: null,
  deploy: null
)
```

