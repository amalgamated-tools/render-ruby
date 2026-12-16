# RenderAPI::TriggerBuildSourceBuild201ResponseAllOfSkippedServicesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** |  |  |
| **reason** | **String** | Why the service did not get a deploy:  - &#x60;suspended&#x60;: the service is suspended. - &#x60;deploys_shut_off&#x60;: Render has temporarily paused deploys for the service&#39;s plan tier.  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::TriggerBuildSourceBuild201ResponseAllOfSkippedServicesInner.new(
  service_id: null,
  reason: null
)
```

