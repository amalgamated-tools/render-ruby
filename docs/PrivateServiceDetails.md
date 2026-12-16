# RenderAPI::PrivateServiceDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **autoscaling** | [**AutoscaleServiceRequest**](AutoscaleServiceRequest.md) |  | [optional] |
| **disk** | [**WebServiceDetailsDisk**](WebServiceDetailsDisk.md) |  | [optional] |
| **env** | [**ServiceEnv**](ServiceEnv.md) |  |  |
| **env_specific_details** | [**EnvSpecificDetails**](EnvSpecificDetails.md) |  |  |
| **num_instances** | **Integer** | For a *manually* scaled service, this is the number of instances the service is scaled to. DOES NOT indicate the number of running instances for an *autoscaled* service. |  |
| **open_ports** | [**Array&lt;ServerPort&gt;**](ServerPort.md) |  | [optional] |
| **parent_server** | [**Resource**](Resource.md) |  | [optional] |
| **plan** | [**Plan**](Plan.md) |  |  |
| **pull_request_previews_enabled** | [**PullRequestPreviewsEnabled**](PullRequestPreviewsEnabled.md) |  | [optional][default to &#39;no&#39;] |
| **previews** | [**Previews**](Previews.md) |  | [optional] |
| **region** | [**Region**](Region.md) |  | [default to &#39;oregon&#39;] |
| **runtime** | [**ServiceRuntime**](ServiceRuntime.md) |  |  |
| **ssh_address** | **String** | The SSH address for the service. Only present for services that have SSH enabled. | [optional] |
| **url** | **String** |  |  |
| **build_plan** | [**BuildPlan**](BuildPlan.md) |  | [default to &#39;starter&#39;] |
| **max_shutdown_delay_seconds** | **Integer** | The maximum amount of time (in seconds) that Render waits for your application process to exit gracefully after sending it a SIGTERM signal. | [optional][default to 30] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PrivateServiceDetails.new(
  autoscaling: null,
  disk: null,
  env: null,
  env_specific_details: null,
  num_instances: null,
  open_ports: null,
  parent_server: null,
  plan: null,
  pull_request_previews_enabled: null,
  previews: null,
  region: null,
  runtime: null,
  ssh_address: null,
  url: null,
  build_plan: null,
  max_shutdown_delay_seconds: null
)
```

