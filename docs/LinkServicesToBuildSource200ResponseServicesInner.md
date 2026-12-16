# RenderAPI::LinkServicesToBuildSource200ResponseServicesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** |  |  |
| **status** | **String** | Free text: see Scripts/build-source-quirks.py. |  |
| **deploy_id** | **String** | The deploy the link started. Absent when it started none, or when &#x60;status&#x60; is &#x60;linked_deploy_queued&#x60;. | [optional] |
| **deploy_skipped_reason** | **String** | Why the service did not get a deploy:  - &#x60;suspended&#x60;: the service is suspended. - &#x60;deploys_shut_off&#x60;: Render has temporarily paused deploys for the service&#39;s plan tier.  | [optional] |
| **error** | **String** | Why the service is &#x60;not_linked&#x60;, or why its deploy didn&#39;t start. Absent when &#x60;linked&#x60; or &#x60;linked_deploy_queued&#x60;. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::LinkServicesToBuildSource200ResponseServicesInner.new(
  service_id: null,
  status: null,
  deploy_id: null,
  deploy_skipped_reason: null,
  error: null
)
```

