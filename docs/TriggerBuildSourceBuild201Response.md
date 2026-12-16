# RenderAPI::TriggerBuildSourceBuild201Response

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
| **deploys** | [**Array&lt;TriggerBuildSourceBuild201ResponseAllOfDeploysInner&gt;**](TriggerBuildSourceBuild201ResponseAllOfDeploysInner.md) | The deploys that the build started, one for each service. |  |
| **skipped_services** | [**Array&lt;TriggerBuildSourceBuild201ResponseAllOfSkippedServicesInner&gt;**](TriggerBuildSourceBuild201ResponseAllOfSkippedServicesInner.md) | Services in &#x60;deploy.serviceScope&#x60; that did not get a deploy, with the reason for each. The build still runs for the other services. For &#x60;autodeploy_only&#x60;, suspended services are not listed.  |  |
| **queued_services** | [**Array&lt;TriggerBuildSourceBuild201ResponseAllOfQueuedServicesInner&gt;**](TriggerBuildSourceBuild201ResponseAllOfQueuedServicesInner.md) | Services in &#x60;deploy.serviceScope&#x60; whose deploy waits in the service&#39;s queue behind a deploy in progress, because the workspace&#39;s overlapping deploy policy is Wait. The queued deploy starts when the one in progress ends.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::TriggerBuildSourceBuild201Response.new(
  id: null,
  build_source_id: null,
  build_run: null,
  image: null,
  created_at: null,
  updated_at: null,
  assets_deleted_at: null,
  deploys: null,
  skipped_services: null,
  queued_services: null
)
```

