# RenderAPI::BackgroundWorkerDetailsPOST

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  | [optional] |
| **autoscaling** | [**AutoscaleServiceRequest**](AutoscaleServiceRequest.md) |  | [optional] |
| **disk** | [**ServiceDisk**](ServiceDisk.md) |  | [optional] |
| **env** | [**ServiceEnv**](ServiceEnv.md) |  | [optional] |
| **runtime** | [**ServiceRuntime**](ServiceRuntime.md) |  | [optional] |
| **env_specific_details** | [**EnvSpecificDetailsPOST**](EnvSpecificDetailsPOST.md) |  | [optional] |
| **num_instances** | **Integer** | Defaults to 1 | [optional][default to 1] |
| **plan** | [**PaidPlan**](PaidPlan.md) |  | [optional][default to &#39;0.5c-512mb&#39;] |
| **pre_deploy_command** | **String** |  | [optional] |
| **pull_request_previews_enabled** | [**PullRequestPreviewsEnabled**](PullRequestPreviewsEnabled.md) |  | [optional][default to &#39;no&#39;] |
| **previews** | [**Previews**](Previews.md) |  | [optional] |
| **region** | [**Region**](Region.md) |  | [optional][default to &#39;oregon&#39;] |
| **max_shutdown_delay_seconds** | **Integer** | The maximum amount of time (in seconds) that Render waits for your application process to exit gracefully after sending it a SIGTERM signal. | [optional][default to 30] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::BackgroundWorkerDetailsPOST.new(
  build_source_id: null,
  autoscaling: null,
  disk: null,
  env: null,
  runtime: null,
  env_specific_details: null,
  num_instances: null,
  plan: null,
  pre_deploy_command: null,
  pull_request_previews_enabled: null,
  previews: null,
  region: null,
  max_shutdown_delay_seconds: null
)
```

