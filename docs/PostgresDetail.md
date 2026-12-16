# RenderAPI::PostgresDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **expires_at** | **Time** | The time at which the database will be expire. Applies to free tier databases only. | [optional] |
| **dashboard_url** | **String** | The URL to view the Postgres instance in the Render Dashboard |  |
| **database_name** | **String** |  |  |
| **database_user** | **String** |  |  |
| **password_encryption** | **String** | Configured default for future password changes. Existing role passwords may use a different format. | [optional][readonly] |
| **environment_id** | **String** |  | [optional] |
| **high_availability_enabled** | **Boolean** |  |  |
| **maintenance** | [**KeyValueDetailMaintenance**](KeyValueDetailMaintenance.md) |  | [optional] |
| **name** | **String** |  |  |
| **owner** | [**Owner**](Owner.md) |  |  |
| **plan** | **String** |  |  |
| **disk_size_gb** | **Integer** |  | [optional] |
| **primary_postgres_id** | **String** |  | [optional] |
| **region** | [**Region**](Region.md) |  | [default to &#39;oregon&#39;] |
| **read_replicas** | [**Array&lt;ReadReplica&gt;**](ReadReplica.md) |  |  |
| **role** | [**DatabaseRole**](DatabaseRole.md) |  |  |
| **status** | [**DatabaseStatus**](DatabaseStatus.md) |  |  |
| **version** | [**PostgresVersion**](PostgresVersion.md) |  |  |
| **minor_version** | **String** |  | [optional] |
| **suspended** | **String** |  |  |
| **suspenders** | [**Array&lt;SuspenderType&gt;**](SuspenderType.md) |  |  |
| **disk_autoscaling_enabled** | **Boolean** |  |  |
| **connection_pool** | **String** | What connection pool to use (if any) out of &#39;pgbouncer&#39; and &#39;none&#39; |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PostgresDetail.new(
  id: null,
  ip_allow_list: null,
  created_at: null,
  updated_at: null,
  expires_at: null,
  dashboard_url: null,
  database_name: null,
  database_user: null,
  password_encryption: null,
  environment_id: null,
  high_availability_enabled: null,
  maintenance: null,
  name: null,
  owner: null,
  plan: null,
  disk_size_gb: null,
  primary_postgres_id: null,
  region: null,
  read_replicas: null,
  role: null,
  status: null,
  version: null,
  minor_version: null,
  suspended: null,
  suspenders: null,
  disk_autoscaling_enabled: null,
  connection_pool: null
)
```

