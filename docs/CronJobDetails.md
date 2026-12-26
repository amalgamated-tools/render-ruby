# RenderAPI::CronJobDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env** | [**ServiceEnv**](ServiceEnv.md) |  |  |
| **env_specific_details** | [**EnvSpecificDetails**](EnvSpecificDetails.md) |  |  |
| **last_successful_run_at** | **Time** |  | [optional] |
| **plan** | [**Plan**](Plan.md) |  |  |
| **region** | [**Region**](Region.md) |  | [default to &#39;oregon&#39;] |
| **runtime** | [**ServiceRuntime**](ServiceRuntime.md) |  |  |
| **schedule** | **String** |  |  |
| **build_plan** | [**BuildPlan**](BuildPlan.md) |  | [default to &#39;starter&#39;] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CronJobDetails.new(
  env: nil,
  env_specific_details: nil,
  last_successful_run_at: nil,
  plan: nil,
  region: nil,
  runtime: nil,
  schedule: nil,
  build_plan: nil
)
```

