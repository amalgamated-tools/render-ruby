# RenderAPI::PostgresPOSTInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **database_name** | **String** |  | [optional][default to &#39;randomly generated&#39;] |
| **database_user** | **String** |  | [optional][default to &#39;randomly generated&#39;] |
| **datadog_api_key** | **String** | The Datadog API key for the Datadog agent to monitor the new database. | [optional] |
| **datadog_site** | **String** | Datadog region to use for monitoring the new database. Defaults to &#39;US1&#39;. | [optional] |
| **name** | **String** | The name of the database as it will appear in the Render Dashboard |  |
| **enable_high_availability** | **Boolean** |  | [optional][default to false] |
| **environment_id** | **String** |  | [optional] |
| **owner_id** | **String** | The ID of the workspace to create the database for |  |
| **plan** | **String** |  |  |
| **disk_size_gb** | **Integer** | The number of gigabytes of disk space to allocate for the database | [optional] |
| **enable_disk_autoscaling** | **Boolean** |  | [optional][default to false] |
| **connection_pool** | **String** | What connection pool to use (if any) out of &#39;pgbouncer&#39; and &#39;none&#39; | [optional][default to &#39;none&#39;] |
| **region** | [**Region**](Region.md) |  | [optional][default to &#39;oregon&#39;] |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **read_replicas** | [**Array&lt;ReadReplicaInput&gt;**](ReadReplicaInput.md) |  | [optional] |
| **version** | [**PostgresVersion**](PostgresVersion.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PostgresPOSTInput.new(
  database_name: null,
  database_user: null,
  datadog_api_key: null,
  datadog_site: US1,
  name: null,
  enable_high_availability: null,
  environment_id: null,
  owner_id: null,
  plan: null,
  disk_size_gb: null,
  enable_disk_autoscaling: null,
  connection_pool: null,
  region: null,
  ip_allow_list: null,
  read_replicas: null,
  version: null
)
```

