# RenderAPI::StaticSiteDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_command** | **String** |  |  |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **parent_server** | [**Resource**](Resource.md) |  | [optional] |
| **publish_path** | **String** |  |  |
| **pull_request_previews_enabled** | [**PullRequestPreviewsEnabled**](PullRequestPreviewsEnabled.md) |  | [optional][default to &#39;no&#39;] |
| **previews** | [**Previews**](Previews.md) |  | [optional] |
| **url** | **String** |  |  |
| **build_plan** | [**BuildPlan**](BuildPlan.md) |  | [default to &#39;starter&#39;] |
| **render_subdomain_policy** | [**RenderSubdomainPolicy**](RenderSubdomainPolicy.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::StaticSiteDetails.new(
  build_command: null,
  ip_allow_list: null,
  parent_server: null,
  publish_path: null,
  pull_request_previews_enabled: null,
  previews: null,
  url: null,
  build_plan: null,
  render_subdomain_policy: null
)
```

