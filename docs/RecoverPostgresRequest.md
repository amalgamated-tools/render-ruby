# RenderAPI::RecoverPostgresRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **restore_name** | **String** | Name of the new database. | [optional] |
| **restore_time** | **Time** | The point in time to restore the database to. See &#x60;/recovery-info&#x60; for restore availability | [optional] |
| **datadog_api_key** | **String** | Datadog API key to use for monitoring the new database. Defaults to the API key of the original database. Use an empty string to prevent copying of the API key to the new database. | [optional] |
| **datadog_site** | **String** | Datadog region code to use for monitoring the new database. Defaults to the region code of the original database. Use an empty string to prevent copying of the region code to the new database. | [optional] |
| **plan** | **String** | The plan to use for the new database. Defaults to the same plan as the original database. Cannot be a lower tier plan than the original database. | [optional] |
| **environment_id** | **String** | The environment to create the new database in. Defaults to the environment of the original database. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RecoverPostgresRequest.new(
  restore_name: null,
  restore_time: null,
  datadog_api_key: null,
  datadog_site: null,
  plan: null,
  environment_id: null
)
```

