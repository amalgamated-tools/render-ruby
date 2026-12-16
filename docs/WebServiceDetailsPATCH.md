# RenderAPI::WebServiceDetailsPATCH

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_specific_details** | [**EnvSpecificDetailsPATCH**](EnvSpecificDetailsPATCH.md) |  | [optional] |
| **health_check_path** | **String** |  | [optional] |
| **maintenance_mode** | [**MaintenanceMode**](MaintenanceMode.md) |  | [optional] |
| **plan** | [**Plan**](Plan.md) |  | [optional] |
| **pre_deploy_command** | **String** |  | [optional] |
| **pull_request_previews_enabled** | [**PullRequestPreviewsEnabled**](PullRequestPreviewsEnabled.md) |  | [optional][default to &#39;no&#39;] |
| **previews** | [**Previews**](Previews.md) |  | [optional] |
| **runtime** | [**ServiceRuntime**](ServiceRuntime.md) |  | [optional] |
| **max_shutdown_delay_seconds** | **Integer** | The maximum amount of time (in seconds) that Render waits for your application process to exit gracefully after sending it a SIGTERM signal. | [optional][default to 30] |
| **render_subdomain_policy** | [**RenderSubdomainPolicy**](RenderSubdomainPolicy.md) |  | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **cache** | [**Cache**](Cache.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::WebServiceDetailsPATCH.new(
  env_specific_details: null,
  health_check_path: null,
  maintenance_mode: null,
  plan: null,
  pre_deploy_command: null,
  pull_request_previews_enabled: null,
  previews: null,
  runtime: null,
  max_shutdown_delay_seconds: null,
  render_subdomain_policy: null,
  ip_allow_list: null,
  cache: null
)
```

