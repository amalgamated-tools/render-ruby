# RenderAPI::ValidateBlueprint200ResponsePlan

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **services** | **Array&lt;String&gt;** | The names of services that would be created as part of the Blueprint. | [optional] |
| **databases** | **Array&lt;String&gt;** | The names of Render Postgres databases that would be created as part of the Blueprint. | [optional] |
| **key_value** | **Array&lt;String&gt;** | The names of Render Key Value instances that would be created as part of the Blueprint. | [optional] |
| **env_groups** | **Array&lt;String&gt;** | The names of environment groups that would be created as part of the Blueprint. | [optional] |
| **workflows** | **Array&lt;String&gt;** | The names of workflows that would be created as part of the Blueprint. | [optional] |
| **total_actions** | **Integer** | The total number of actions that would be performed by the Blueprint. In addition to created resources, this includes modifications to individual configuration fields. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ValidateBlueprint200ResponsePlan.new(
  services: null,
  databases: null,
  key_value: null,
  env_groups: null,
  workflows: null,
  total_actions: null
)
```

