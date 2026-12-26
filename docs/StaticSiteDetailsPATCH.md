# RenderAPI::StaticSiteDetailsPATCH

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_command** | **String** |  | [optional] |
| **publish_path** | **String** |  | [optional] |
| **pull_request_previews_enabled** | [**PullRequestPreviewsEnabled**](PullRequestPreviewsEnabled.md) |  | [optional][default to &#39;no&#39;] |
| **previews** | [**Previews**](Previews.md) |  | [optional] |
| **render_subdomain_policy** | [**RenderSubdomainPolicy**](RenderSubdomainPolicy.md) |  | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::StaticSiteDetailsPATCH.new(
  build_command: nil,
  publish_path: nil,
  pull_request_previews_enabled: nil,
  previews: nil,
  render_subdomain_policy: nil,
  ip_allow_list: nil
)
```

