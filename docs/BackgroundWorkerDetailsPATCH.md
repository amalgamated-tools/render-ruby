# RenderAPI::BackgroundWorkerDetailsPATCH

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_specific_details** | [**EnvSpecificDetailsPATCH**](EnvSpecificDetailsPATCH.md) |  | [optional] |
| **plan** | [**PaidPlan**](PaidPlan.md) |  | [optional][default to &#39;0.5c-512mb&#39;] |
| **pre_deploy_command** | **String** |  | [optional] |
| **pull_request_previews_enabled** | [**PullRequestPreviewsEnabled**](PullRequestPreviewsEnabled.md) |  | [optional][default to &#39;no&#39;] |
| **previews** | [**Previews**](Previews.md) |  | [optional] |
| **runtime** | [**ServiceRuntime**](ServiceRuntime.md) |  | [optional] |
| **max_shutdown_delay_seconds** | **Integer** | The maximum amount of time (in seconds) that Render waits for your application process to exit gracefully after sending it a SIGTERM signal. | [optional][default to 30] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::BackgroundWorkerDetailsPATCH.new(
  env_specific_details: null,
  plan: null,
  pre_deploy_command: null,
  pull_request_previews_enabled: null,
  previews: null,
  runtime: null,
  max_shutdown_delay_seconds: null
)
```

