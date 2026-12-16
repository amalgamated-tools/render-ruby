# RenderAPI::CronJobDetailsPATCH

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_specific_details** | [**EnvSpecificDetailsPATCH**](EnvSpecificDetailsPATCH.md) |  | [optional] |
| **plan** | [**PaidPlan**](PaidPlan.md) |  | [optional][default to &#39;0.5c-512mb&#39;] |
| **schedule** | **String** |  | [optional] |
| **runtime** | [**ServiceRuntime**](ServiceRuntime.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CronJobDetailsPATCH.new(
  env_specific_details: null,
  plan: null,
  schedule: null,
  runtime: null
)
```

