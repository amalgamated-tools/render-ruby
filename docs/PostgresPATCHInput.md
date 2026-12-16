# RenderAPI::PostgresPATCHInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **password_encryption** | **String** | Switch the default for future password changes to SCRAM. Runs immediate maintenance on the primary and its read replicas. | [optional] |
| **name** | **String** |  | [optional] |
| **plan** | **String** |  | [optional] |
| **disk_size_gb** | **Integer** | The number of gigabytes of disk space to allocate for the database | [optional] |
| **enable_disk_autoscaling** | **Boolean** |  | [optional] |
| **connection_pool** | **String** | What connection pool to use (if any) out of &#39;pgbouncer&#39; and &#39;none&#39; | [optional][default to &#39;none&#39;] |
| **enable_high_availability** | **Boolean** |  | [optional] |
| **datadog_api_key** | **String** | The Datadog API key for the Datadog agent to monitor the database. Pass empty string to remove. Restarts Postgres on change. | [optional] |
| **datadog_site** | **String** | Datadog region to use for monitoring the new database. Defaults to &#39;US1&#39;. | [optional] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **read_replicas** | [**Array&lt;ReadReplicaInput&gt;**](ReadReplicaInput.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PostgresPATCHInput.new(
  password_encryption: null,
  name: null,
  plan: null,
  disk_size_gb: null,
  enable_disk_autoscaling: null,
  connection_pool: null,
  enable_high_availability: null,
  datadog_api_key: null,
  datadog_site: US1,
  ip_allow_list: null,
  read_replicas: null
)
```

