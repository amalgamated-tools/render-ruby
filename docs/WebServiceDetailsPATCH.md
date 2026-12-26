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
  env_specific_details: nil,
  health_check_path: nil,
  maintenance_mode: nil,
  plan: nil,
  pre_deploy_command: nil,
  pull_request_previews_enabled: nil,
  previews: nil,
  runtime: nil,
  max_shutdown_delay_seconds: nil,
  render_subdomain_policy: nil,
  ip_allow_list: nil,
  cache: nil
)
```

