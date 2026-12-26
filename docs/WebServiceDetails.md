# RenderAPI::WebServiceDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **autoscaling** | [**AutoscaleServiceRequest**](AutoscaleServiceRequest.md) |  | [optional] |
| **cache** | [**Cache**](Cache.md) |  | [optional] |
| **disk** | [**WebServiceDetailsDisk**](WebServiceDetailsDisk.md) |  | [optional] |
| **env** | [**ServiceEnv**](ServiceEnv.md) |  |  |
| **env_specific_details** | [**EnvSpecificDetails**](EnvSpecificDetails.md) |  |  |
| **health_check_path** | **String** |  |  |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **maintenance_mode** | [**MaintenanceMode**](MaintenanceMode.md) |  | [optional] |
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
| **render_subdomain_policy** | [**RenderSubdomainPolicy**](RenderSubdomainPolicy.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::WebServiceDetails.new(
  autoscaling: nil,
  cache: nil,
  disk: nil,
  env: nil,
  env_specific_details: nil,
  health_check_path: nil,
  ip_allow_list: nil,
  maintenance_mode: nil,
  num_instances: nil,
  open_ports: nil,
  parent_server: nil,
  plan: nil,
  pull_request_previews_enabled: nil,
  previews: nil,
  region: nil,
  runtime: nil,
  ssh_address: nil,
  url: nil,
  build_plan: nil,
  max_shutdown_delay_seconds: nil,
  render_subdomain_policy: nil
)
```

