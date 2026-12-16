# RenderAPI::CronJobDetailsPOST

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  | [optional] |
| **env** | [**ServiceEnv**](ServiceEnv.md) |  | [optional] |
| **runtime** | [**ServiceRuntime**](ServiceRuntime.md) |  | [optional] |
| **env_specific_details** | [**EnvSpecificDetails**](EnvSpecificDetails.md) |  | [optional] |
| **plan** | [**PaidPlan**](PaidPlan.md) |  | [optional][default to &#39;0.5c-512mb&#39;] |
| **region** | [**Region**](Region.md) |  | [optional][default to &#39;oregon&#39;] |
| **schedule** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CronJobDetailsPOST.new(
  build_source_id: null,
  env: null,
  runtime: null,
  env_specific_details: null,
  plan: null,
  region: null,
  schedule: null
)
```

