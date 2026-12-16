# RenderAPI::StaticSiteDetailsPOST

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_command** | **String** |  | [optional] |
| **headers** | [**Array&lt;HeaderInput&gt;**](HeaderInput.md) |  | [optional] |
| **publish_path** | **String** | Defaults to \&quot;public\&quot; | [optional] |
| **pull_request_previews_enabled** | [**PullRequestPreviewsEnabled**](PullRequestPreviewsEnabled.md) |  | [optional][default to &#39;no&#39;] |
| **previews** | [**Previews**](Previews.md) |  | [optional] |
| **routes** | [**Array&lt;RoutePost&gt;**](RoutePost.md) |  | [optional] |
| **render_subdomain_policy** | [**RenderSubdomainPolicy**](RenderSubdomainPolicy.md) |  | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::StaticSiteDetailsPOST.new(
  build_command: null,
  headers: null,
  publish_path: null,
  pull_request_previews_enabled: null,
  previews: null,
  routes: null,
  render_subdomain_policy: null,
  ip_allow_list: null
)
```

