# RenderAPI::PostgresApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_postgres**](PostgresApi.md#create_postgres) | **POST** /postgres | Create Postgres instance |
| [**create_postgres_export**](PostgresApi.md#create_postgres_export) | **POST** /postgres/{postgresId}/export | Create Postgres export |
| [**create_postgres_user**](PostgresApi.md#create_postgres_user) | **POST** /postgres/{postgresId}/credentials | Create PostgreSQL User |
| [**delete_postgres**](PostgresApi.md#delete_postgres) | **DELETE** /postgres/{postgresId} | Delete Postgres instance |
| [**delete_postgres_user**](PostgresApi.md#delete_postgres_user) | **DELETE** /postgres/{postgresId}/credentials/{username} | Delete PostgreSQL User |
| [**failover_postgres**](PostgresApi.md#failover_postgres) | **POST** /postgres/{postgresId}/failover | Failover Postgres instance |
| [**list_postgres**](PostgresApi.md#list_postgres) | **GET** /postgres | List Postgres instances |
| [**list_postgres_export**](PostgresApi.md#list_postgres_export) | **GET** /postgres/{postgresId}/export | List Postgres exports |
| [**list_postgres_processes**](PostgresApi.md#list_postgres_processes) | **GET** /postgres/{postgresId}/query/processes | List live queries |
| [**list_postgres_sizes**](PostgresApi.md#list_postgres_sizes) | **GET** /postgres/{postgresId}/query/sizes | List database, table, and index sizes |
| [**list_postgres_table_scans**](PostgresApi.md#list_postgres_table_scans) | **GET** /postgres/{postgresId}/query/table-scans | List table scans |
| [**list_postgres_top_queries**](PostgresApi.md#list_postgres_top_queries) | **GET** /postgres/{postgresId}/query/top-queries | List top queries |
| [**list_postgres_users**](PostgresApi.md#list_postgres_users) | **GET** /postgres/{postgresId}/credentials | List PostgreSQL Users |
| [**recover_postgres**](PostgresApi.md#recover_postgres) | **POST** /postgres/{postgresId}/recovery | Trigger point-in-time recovery |
| [**restart_postgres**](PostgresApi.md#restart_postgres) | **POST** /postgres/{postgresId}/restart | Restart Postgres instance |
| [**resume_postgres**](PostgresApi.md#resume_postgres) | **POST** /postgres/{postgresId}/resume | Resume Postgres instance |
| [**retrieve_postgres**](PostgresApi.md#retrieve_postgres) | **GET** /postgres/{postgresId} | Retrieve Postgres instance |
| [**retrieve_postgres_connection_info**](PostgresApi.md#retrieve_postgres_connection_info) | **GET** /postgres/{postgresId}/connection-info | Retrieve Postgres connection info |
| [**retrieve_postgres_recovery_info**](PostgresApi.md#retrieve_postgres_recovery_info) | **GET** /postgres/{postgresId}/recovery | Retrieve point-in-time recovery status |
| [**suspend_postgres**](PostgresApi.md#suspend_postgres) | **POST** /postgres/{postgresId}/suspend | Suspend Postgres instance |
| [**update_postgres**](PostgresApi.md#update_postgres) | **PATCH** /postgres/{postgresId} | Update Postgres instance |


## create_postgres

> <PostgresDetail> create_postgres(postgres_post_input)

Create Postgres instance

Create a new Postgres instance. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_post_input = RenderAPI::PostgresPOSTInput.new({name: 'name_example', owner_id: 'owner_id_example', plan: 'free', version: RenderAPI::PostgresVersion::N11}) # PostgresPOSTInput | 

begin
  # Create Postgres instance
  result = api_instance.create_postgres(postgres_post_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->create_postgres: #{e}"
end
```

#### Using the create_postgres_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostgresDetail>, Integer, Hash)> create_postgres_with_http_info(postgres_post_input)

```ruby
begin
  # Create Postgres instance
  data, status_code, headers = api_instance.create_postgres_with_http_info(postgres_post_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostgresDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->create_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_post_input** | [**PostgresPOSTInput**](PostgresPOSTInput.md) |  |  |

### Return type

[**PostgresDetail**](PostgresDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_postgres_export

> create_postgres_export(postgres_id)

Create Postgres export

Create an [export](https://render.com/docs/postgresql-backups#logical-backups) of a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Create Postgres export
  api_instance.create_postgres_export(postgres_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->create_postgres_export: #{e}"
end
```

#### Using the create_postgres_export_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> create_postgres_export_with_http_info(postgres_id)

```ruby
begin
  # Create Postgres export
  data, status_code, headers = api_instance.create_postgres_export_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->create_postgres_export_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_postgres_user

> create_postgres_user(postgres_id, create_postgres_user_request)

Create PostgreSQL User

Create a new PostgreSQL user for the Render Postgres instance with the provided ID. This becomes the database's new \"default\" user. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 
create_postgres_user_request = RenderAPI::CreatePostgresUserRequest.new({username: 'username_example'}) # CreatePostgresUserRequest | 

begin
  # Create PostgreSQL User
  api_instance.create_postgres_user(postgres_id, create_postgres_user_request)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->create_postgres_user: #{e}"
end
```

#### Using the create_postgres_user_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> create_postgres_user_with_http_info(postgres_id, create_postgres_user_request)

```ruby
begin
  # Create PostgreSQL User
  data, status_code, headers = api_instance.create_postgres_user_with_http_info(postgres_id, create_postgres_user_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->create_postgres_user_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |
| **create_postgres_user_request** | [**CreatePostgresUserRequest**](CreatePostgresUserRequest.md) |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_postgres

> delete_postgres(postgres_id)

Delete Postgres instance

Delete a Postgres instance by ID. This operation is irreversible, and all data will be lost. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Delete Postgres instance
  api_instance.delete_postgres(postgres_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->delete_postgres: #{e}"
end
```

#### Using the delete_postgres_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_postgres_with_http_info(postgres_id)

```ruby
begin
  # Delete Postgres instance
  data, status_code, headers = api_instance.delete_postgres_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->delete_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_postgres_user

> delete_postgres_user(postgres_id, username)

Delete PostgreSQL User

Delete a PostgreSQL user from the Render Postgres instance with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 
username = 'username_example' # String | 

begin
  # Delete PostgreSQL User
  api_instance.delete_postgres_user(postgres_id, username)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->delete_postgres_user: #{e}"
end
```

#### Using the delete_postgres_user_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_postgres_user_with_http_info(postgres_id, username)

```ruby
begin
  # Delete PostgreSQL User
  data, status_code, headers = api_instance.delete_postgres_user_with_http_info(postgres_id, username)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->delete_postgres_user_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |
| **username** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## failover_postgres

> failover_postgres(postgres_id)

Failover Postgres instance

Failover a [highly available Postgres](https://render.com/docs/postgresql-high-availability) instance. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Failover Postgres instance
  api_instance.failover_postgres(postgres_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->failover_postgres: #{e}"
end
```

#### Using the failover_postgres_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> failover_postgres_with_http_info(postgres_id)

```ruby
begin
  # Failover Postgres instance
  data, status_code, headers = api_instance.failover_postgres_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->failover_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_postgres

> <Array<PostgresWithCursor>> list_postgres(opts)

List Postgres instances

List Postgres instances matching the provided filters. If no filters are provided, all Postgres instances are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
opts = {
  name: ['inner_example'], # Array<String> | Filter by name
  region: [RenderAPI::Region::FRANKFURT], # Array<Region> | Filter by resource region
  suspended: ['suspended'], # Array<String> | Filter resources based on whether they're suspended or not suspended
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for resources created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp)
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  environment_id: ['inner_example'], # Array<String> | Filter for resources that belong to an environment
  include_replicas: true, # Boolean | Include replicas in the response
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List Postgres instances
  result = api_instance.list_postgres(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres: #{e}"
end
```

#### Using the list_postgres_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<PostgresWithCursor>>, Integer, Hash)> list_postgres_with_http_info(opts)

```ruby
begin
  # List Postgres instances
  data, status_code, headers = api_instance.list_postgres_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<PostgresWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **region** | [**Array&lt;Region&gt;**](Region.md) | Filter by resource region | [optional] |
| **suspended** | [**Array&lt;String&gt;**](String.md) | Filter resources based on whether they&#39;re suspended or not suspended | [optional] |
| **created_before** | **Time** | Filter for resources created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for resources created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **environment_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources that belong to an environment | [optional] |
| **include_replicas** | **Boolean** | Include replicas in the response | [optional][default to true] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;PostgresWithCursor&gt;**](PostgresWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_postgres_export

> <Array<ListPostgresExport200ResponseInner>> list_postgres_export(postgres_id)

List Postgres exports

List [exports](https://render.com/docs/postgresql-backups#logical-backups) for a Postgres instance by ID. Returns a URL to download the export. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # List Postgres exports
  result = api_instance.list_postgres_export(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_export: #{e}"
end
```

#### Using the list_postgres_export_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListPostgresExport200ResponseInner>>, Integer, Hash)> list_postgres_export_with_http_info(postgres_id)

```ruby
begin
  # List Postgres exports
  data, status_code, headers = api_instance.list_postgres_export_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListPostgresExport200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_export_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**Array&lt;ListPostgresExport200ResponseInner&gt;**](ListPostgresExport200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_postgres_processes

> <ListPostgresProcesses200Response> list_postgres_processes(postgres_id)

List live queries

List currently running queries (from `pg_stat_activity`) on a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # List live queries
  result = api_instance.list_postgres_processes(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_processes: #{e}"
end
```

#### Using the list_postgres_processes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPostgresProcesses200Response>, Integer, Hash)> list_postgres_processes_with_http_info(postgres_id)

```ruby
begin
  # List live queries
  data, status_code, headers = api_instance.list_postgres_processes_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPostgresProcesses200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_processes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**ListPostgresProcesses200Response**](ListPostgresProcesses200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_postgres_sizes

> <ListPostgresSizes200Response> list_postgres_sizes(postgres_id)

List database, table, and index sizes

List the sizes of databases, tables, and indexes on a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # List database, table, and index sizes
  result = api_instance.list_postgres_sizes(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_sizes: #{e}"
end
```

#### Using the list_postgres_sizes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPostgresSizes200Response>, Integer, Hash)> list_postgres_sizes_with_http_info(postgres_id)

```ruby
begin
  # List database, table, and index sizes
  data, status_code, headers = api_instance.list_postgres_sizes_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPostgresSizes200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_sizes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**ListPostgresSizes200Response**](ListPostgresSizes200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_postgres_table_scans

> <ListPostgresTableScans200Response> list_postgres_table_scans(postgres_id)

List table scans

List the number of sequential scans performed against each table on a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # List table scans
  result = api_instance.list_postgres_table_scans(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_table_scans: #{e}"
end
```

#### Using the list_postgres_table_scans_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPostgresTableScans200Response>, Integer, Hash)> list_postgres_table_scans_with_http_info(postgres_id)

```ruby
begin
  # List table scans
  data, status_code, headers = api_instance.list_postgres_table_scans_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPostgresTableScans200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_table_scans_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**ListPostgresTableScans200Response**](ListPostgresTableScans200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_postgres_top_queries

> <ListPostgresTopQueries200Response> list_postgres_top_queries(postgres_id)

List top queries

List the top 50 queries by total execution time (from `pg_stat_statements`) on a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # List top queries
  result = api_instance.list_postgres_top_queries(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_top_queries: #{e}"
end
```

#### Using the list_postgres_top_queries_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPostgresTopQueries200Response>, Integer, Hash)> list_postgres_top_queries_with_http_info(postgres_id)

```ruby
begin
  # List top queries
  data, status_code, headers = api_instance.list_postgres_top_queries_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPostgresTopQueries200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_top_queries_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**ListPostgresTopQueries200Response**](ListPostgresTopQueries200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_postgres_users

> <Array<ListPostgresUsers200ResponseInner>> list_postgres_users(postgres_id)

List PostgreSQL Users

List PostgreSQL users for the Render Postgres instance with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # List PostgreSQL Users
  result = api_instance.list_postgres_users(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_users: #{e}"
end
```

#### Using the list_postgres_users_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListPostgresUsers200ResponseInner>>, Integer, Hash)> list_postgres_users_with_http_info(postgres_id)

```ruby
begin
  # List PostgreSQL Users
  data, status_code, headers = api_instance.list_postgres_users_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListPostgresUsers200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->list_postgres_users_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**Array&lt;ListPostgresUsers200ResponseInner&gt;**](ListPostgresUsers200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## recover_postgres

> <PostgresDetail> recover_postgres(postgres_id, recover_postgres_request)

Trigger point-in-time recovery

Trigger [point-in-time recovery](https://render.com/docs/postgresql-backups) on the Postgres instance with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 
recover_postgres_request = RenderAPI::RecoverPostgresRequest.new # RecoverPostgresRequest | 

begin
  # Trigger point-in-time recovery
  result = api_instance.recover_postgres(postgres_id, recover_postgres_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->recover_postgres: #{e}"
end
```

#### Using the recover_postgres_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostgresDetail>, Integer, Hash)> recover_postgres_with_http_info(postgres_id, recover_postgres_request)

```ruby
begin
  # Trigger point-in-time recovery
  data, status_code, headers = api_instance.recover_postgres_with_http_info(postgres_id, recover_postgres_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostgresDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->recover_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |
| **recover_postgres_request** | [**RecoverPostgresRequest**](RecoverPostgresRequest.md) |  |  |

### Return type

[**PostgresDetail**](PostgresDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## restart_postgres

> restart_postgres(postgres_id)

Restart Postgres instance

Restart a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Restart Postgres instance
  api_instance.restart_postgres(postgres_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->restart_postgres: #{e}"
end
```

#### Using the restart_postgres_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> restart_postgres_with_http_info(postgres_id)

```ruby
begin
  # Restart Postgres instance
  data, status_code, headers = api_instance.restart_postgres_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->restart_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## resume_postgres

> resume_postgres(postgres_id)

Resume Postgres instance

Resume a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Resume Postgres instance
  api_instance.resume_postgres(postgres_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->resume_postgres: #{e}"
end
```

#### Using the resume_postgres_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> resume_postgres_with_http_info(postgres_id)

```ruby
begin
  # Resume Postgres instance
  data, status_code, headers = api_instance.resume_postgres_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->resume_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_postgres

> <PostgresDetail> retrieve_postgres(postgres_id)

Retrieve Postgres instance

Retrieve a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Retrieve Postgres instance
  result = api_instance.retrieve_postgres(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->retrieve_postgres: #{e}"
end
```

#### Using the retrieve_postgres_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostgresDetail>, Integer, Hash)> retrieve_postgres_with_http_info(postgres_id)

```ruby
begin
  # Retrieve Postgres instance
  data, status_code, headers = api_instance.retrieve_postgres_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostgresDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->retrieve_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**PostgresDetail**](PostgresDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_postgres_connection_info

> <PostgresConnectionInfo> retrieve_postgres_connection_info(postgres_id)

Retrieve Postgres connection info

Retrieve connection info for a Postgres instance by ID. Connection info includes sensitive information. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Retrieve Postgres connection info
  result = api_instance.retrieve_postgres_connection_info(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->retrieve_postgres_connection_info: #{e}"
end
```

#### Using the retrieve_postgres_connection_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostgresConnectionInfo>, Integer, Hash)> retrieve_postgres_connection_info_with_http_info(postgres_id)

```ruby
begin
  # Retrieve Postgres connection info
  data, status_code, headers = api_instance.retrieve_postgres_connection_info_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostgresConnectionInfo>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->retrieve_postgres_connection_info_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**PostgresConnectionInfo**](PostgresConnectionInfo.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_postgres_recovery_info

> <RetrievePostgresRecoveryInfo200Response> retrieve_postgres_recovery_info(postgres_id)

Retrieve point-in-time recovery status

Retrieve information on the availability of Postgres point-in-time recovery for a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Retrieve point-in-time recovery status
  result = api_instance.retrieve_postgres_recovery_info(postgres_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->retrieve_postgres_recovery_info: #{e}"
end
```

#### Using the retrieve_postgres_recovery_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrievePostgresRecoveryInfo200Response>, Integer, Hash)> retrieve_postgres_recovery_info_with_http_info(postgres_id)

```ruby
begin
  # Retrieve point-in-time recovery status
  data, status_code, headers = api_instance.retrieve_postgres_recovery_info_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrievePostgresRecoveryInfo200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->retrieve_postgres_recovery_info_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

[**RetrievePostgresRecoveryInfo200Response**](RetrievePostgresRecoveryInfo200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## suspend_postgres

> suspend_postgres(postgres_id)

Suspend Postgres instance

Suspend a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 

begin
  # Suspend Postgres instance
  api_instance.suspend_postgres(postgres_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->suspend_postgres: #{e}"
end
```

#### Using the suspend_postgres_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> suspend_postgres_with_http_info(postgres_id)

```ruby
begin
  # Suspend Postgres instance
  data, status_code, headers = api_instance.suspend_postgres_with_http_info(postgres_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->suspend_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_postgres

> <PostgresDetail> update_postgres(postgres_id, postgres_patch_input)

Update Postgres instance

Update a Postgres instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::PostgresApi.new
postgres_id = 'postgres_id_example' # String | 
postgres_patch_input = RenderAPI::PostgresPATCHInput.new # PostgresPATCHInput | 

begin
  # Update Postgres instance
  result = api_instance.update_postgres(postgres_id, postgres_patch_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->update_postgres: #{e}"
end
```

#### Using the update_postgres_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostgresDetail>, Integer, Hash)> update_postgres_with_http_info(postgres_id, postgres_patch_input)

```ruby
begin
  # Update Postgres instance
  data, status_code, headers = api_instance.update_postgres_with_http_info(postgres_id, postgres_patch_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostgresDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling PostgresApi->update_postgres_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **postgres_id** | **String** |  |  |
| **postgres_patch_input** | [**PostgresPATCHInput**](PostgresPATCHInput.md) |  |  |

### Return type

[**PostgresDetail**](PostgresDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

