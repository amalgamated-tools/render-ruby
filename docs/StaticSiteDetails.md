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
  build_command: nil,
  ip_allow_list: nil,
  parent_server: nil,
  publish_path: nil,
  pull_request_previews_enabled: nil,
  previews: nil,
  url: nil,
  build_plan: nil,
  render_subdomain_policy: nil
)
```

