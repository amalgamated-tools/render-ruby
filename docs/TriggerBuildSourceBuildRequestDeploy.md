# RenderAPI::TriggerBuildSourceBuildRequestDeploy

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_scope** | **String** | Which linked services the build deploys to:  - &#x60;autodeploy_only&#x60;: every linked service with autodeploy on, including services set to deploy after CI checks pass. Services with autodeploy off do not get a deploy. - &#x60;none&#x60;: no services. The build runs and deploys nothing. - &#x60;custom&#x60;: the linked services in &#x60;serviceIds&#x60;, regardless of their autodeploy setting.  |  |
| **service_ids** | **Array&lt;String&gt;** | IDs of the linked services to deploy to. Required when &#x60;serviceScope&#x60; is &#x60;custom&#x60;, and not allowed with the other scopes. You must be authorized to trigger a deploy for each service that you include in this list.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::TriggerBuildSourceBuildRequestDeploy.new(
  service_scope: null,
  service_ids: null
)
```

