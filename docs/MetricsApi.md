# RenderAPI::MetricsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**delete_owner_metrics_stream**](MetricsApi.md#delete_owner_metrics_stream) | **DELETE** /metrics-stream/{ownerId} | Delete metrics stream |
| [**get_active_connections**](MetricsApi.md#get_active_connections) | **GET** /metrics/active-connections | Get active connection count |
| [**get_bandwidth**](MetricsApi.md#get_bandwidth) | **GET** /metrics/bandwidth | Get bandwidth usage |
| [**get_bandwidth_sources**](MetricsApi.md#get_bandwidth_sources) | **GET** /metrics/bandwidth-sources | Get bandwidth usage breakdown by traffic source |
| [**get_cpu**](MetricsApi.md#get_cpu) | **GET** /metrics/cpu | Get CPU usage |
| [**get_cpu_limit**](MetricsApi.md#get_cpu_limit) | **GET** /metrics/cpu-limit | Get CPU limit |
| [**get_cpu_target**](MetricsApi.md#get_cpu_target) | **GET** /metrics/cpu-target | Get CPU target |
| [**get_disk_capacity**](MetricsApi.md#get_disk_capacity) | **GET** /metrics/disk-capacity | Get disk capacity |
| [**get_disk_usage**](MetricsApi.md#get_disk_usage) | **GET** /metrics/disk-usage | Get disk usage |
| [**get_http_latency**](MetricsApi.md#get_http_latency) | **GET** /metrics/http-latency | Get HTTP latency |
| [**get_http_requests**](MetricsApi.md#get_http_requests) | **GET** /metrics/http-requests | Get HTTP request count |
| [**get_instance_count**](MetricsApi.md#get_instance_count) | **GET** /metrics/instance-count | Get instance count |
| [**get_memory**](MetricsApi.md#get_memory) | **GET** /metrics/memory | Get memory usage |
| [**get_memory_limit**](MetricsApi.md#get_memory_limit) | **GET** /metrics/memory-limit | Get memory limit |
| [**get_memory_target**](MetricsApi.md#get_memory_target) | **GET** /metrics/memory-target | Get memory target |
| [**get_owner_metrics_stream**](MetricsApi.md#get_owner_metrics_stream) | **GET** /metrics-stream/{ownerId} | Retrieve metrics stream |
| [**get_postgres_database_size**](MetricsApi.md#get_postgres_database_size) | **GET** /metrics/postgres-database-size | Get database size |
| [**get_postgres_load**](MetricsApi.md#get_postgres_load) | **GET** /metrics/postgres-load | Get Postgres load |
| [**get_postgres_replication_slot_active**](MetricsApi.md#get_postgres_replication_slot_active) | **GET** /metrics/postgres-replication-slot-active | Get logical replication slot activity |
| [**get_postgres_replication_slot_lag**](MetricsApi.md#get_postgres_replication_slot_lag) | **GET** /metrics/postgres-replication-slot-lag | Get logical replication slot lag |
| [**get_postgres_replication_slot_retained_wal**](MetricsApi.md#get_postgres_replication_slot_retained_wal) | **GET** /metrics/postgres-replication-slot-retained-wal | Get logical replication slot retained WAL |
| [**get_postgres_transaction_id_exhaustion**](MetricsApi.md#get_postgres_transaction_id_exhaustion) | **GET** /metrics/postgres-transaction-id-exhaustion | Get transaction ID exhaustion |
| [**get_postgres_transaction_id_exhaustion_limit**](MetricsApi.md#get_postgres_transaction_id_exhaustion_limit) | **GET** /metrics/postgres-transaction-id-exhaustion-limit | Get transaction ID exhaustion limit |
| [**get_replication_lag**](MetricsApi.md#get_replication_lag) | **GET** /metrics/replication-lag | Get replica lag |
| [**get_task_runs_completed**](MetricsApi.md#get_task_runs_completed) | **GET** /metrics/task-runs-completed | Get task runs completed count |
| [**get_task_runs_queued**](MetricsApi.md#get_task_runs_queued) | **GET** /metrics/task-runs-queued | Get task runs queued count |
| [**list_application_filter_values**](MetricsApi.md#list_application_filter_values) | **GET** /metrics/filters/application | List queryable instance values |
| [**list_http_filter_values**](MetricsApi.md#list_http_filter_values) | **GET** /metrics/filters/http | List queryable status codes and host values |
| [**list_path_filter_values**](MetricsApi.md#list_path_filter_values) | **GET** /metrics/filters/path | List queryable paths |
| [**upsert_owner_metrics_stream**](MetricsApi.md#upsert_owner_metrics_stream) | **PUT** /metrics-stream/{ownerId} | Create or update metrics stream |


## delete_owner_metrics_stream

> delete_owner_metrics_stream(owner_id)

Delete metrics stream

Deletes the metrics stream for the specified workspace.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return metrics stream information for

begin
  # Delete metrics stream
  api_instance.delete_owner_metrics_stream(owner_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->delete_owner_metrics_stream: #{e}"
end
```

#### Using the delete_owner_metrics_stream_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_owner_metrics_stream_with_http_info(owner_id)

```ruby
begin
  # Delete metrics stream
  data, status_code, headers = api_instance.delete_owner_metrics_stream_with_http_info(owner_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->delete_owner_metrics_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return metrics stream information for |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_active_connections

> <Array<GetCpu200ResponseInner>> get_active_connections(opts)

Get active connection count

Get the number of active connections for one or more Postgres databases or Redis instances. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources Postgres ids or Redis ids
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get active connection count
  result = api_instance.get_active_connections(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_active_connections: #{e}"
end
```

#### Using the get_active_connections_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_active_connections_with_http_info(opts)

```ruby
begin
  # Get active connection count
  data, status_code, headers = api_instance.get_active_connections_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_active_connections_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources Postgres ids or Redis ids | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_bandwidth

> <Array<GetCpu200ResponseInner>> get_bandwidth(opts)

Get bandwidth usage

Get bandwidth usage for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resource: 'srv-xxxxx', # String | Service ID to query. When multiple service ids are provided, they are ORed together
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get bandwidth usage
  result = api_instance.get_bandwidth(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_bandwidth: #{e}"
end
```

#### Using the get_bandwidth_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_bandwidth_with_http_info(opts)

```ruby
begin
  # Get bandwidth usage
  data, status_code, headers = api_instance.get_bandwidth_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_bandwidth_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resource** | **String** | Service ID to query. When multiple service ids are provided, they are ORed together | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_bandwidth_sources

> <Array<GetCpu200ResponseInner>> get_bandwidth_sources(opts)

Get bandwidth usage breakdown by traffic source

Get bandwidth usage for one or more resources broken down by traffic source (HTTP, WebSocket, NAT, PrivateLink).  Returns hourly data points with traffic source breakdown. Traffic source data is available from March 9, 2025 onwards. Queries for earlier dates will return a 400 Bad Request error. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resource: 'srv-xxxxx', # String | Service ID to query. When multiple service ids are provided, they are ORed together
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get bandwidth usage breakdown by traffic source
  result = api_instance.get_bandwidth_sources(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_bandwidth_sources: #{e}"
end
```

#### Using the get_bandwidth_sources_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_bandwidth_sources_with_http_info(opts)

```ruby
begin
  # Get bandwidth usage breakdown by traffic source
  data, status_code, headers = api_instance.get_bandwidth_sources_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_bandwidth_sources_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resource** | **String** | Service ID to query. When multiple service ids are provided, they are ORed together | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_cpu

> <Array<GetCpu200ResponseInner>> get_cpu(opts)

Get CPU usage

Get CPU usage for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  instance: 'srv-xxxxx-yyyy', # String | Instance ID to query. When multiple instance ID query params are provided, they are ORed together
  aggregation_method: 'AVG', # String | The aggregation method to apply to multiple time series
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get CPU usage
  result = api_instance.get_cpu(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_cpu: #{e}"
end
```

#### Using the get_cpu_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_cpu_with_http_info(opts)

```ruby
begin
  # Get CPU usage
  data, status_code, headers = api_instance.get_cpu_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_cpu_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **instance** | **String** | Instance ID to query. When multiple instance ID query params are provided, they are ORed together | [optional] |
| **aggregation_method** | **String** | The aggregation method to apply to multiple time series | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_cpu_limit

> <Array<GetCpu200ResponseInner>> get_cpu_limit(opts)

Get CPU limit

Get the CPU limit for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  instance: 'srv-xxxxx-yyyy', # String | Instance ID to query. When multiple instance ID query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get CPU limit
  result = api_instance.get_cpu_limit(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_cpu_limit: #{e}"
end
```

#### Using the get_cpu_limit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_cpu_limit_with_http_info(opts)

```ruby
begin
  # Get CPU limit
  data, status_code, headers = api_instance.get_cpu_limit_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_cpu_limit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **instance** | **String** | Instance ID to query. When multiple instance ID query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_cpu_target

> <Array<GetCpu200ResponseInner>> get_cpu_target(opts)

Get CPU target

Get CPU target for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  instance: 'srv-xxxxx-yyyy', # String | Instance ID to query. When multiple instance ID query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get CPU target
  result = api_instance.get_cpu_target(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_cpu_target: #{e}"
end
```

#### Using the get_cpu_target_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_cpu_target_with_http_info(opts)

```ruby
begin
  # Get CPU target
  data, status_code, headers = api_instance.get_cpu_target_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_cpu_target_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **instance** | **String** | Instance ID to query. When multiple instance ID query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_disk_capacity

> <Array<GetCpu200ResponseInner>> get_disk_capacity(opts)

Get disk capacity

Get persistent disk capacity for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get disk capacity
  result = api_instance.get_disk_capacity(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_disk_capacity: #{e}"
end
```

#### Using the get_disk_capacity_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_disk_capacity_with_http_info(opts)

```ruby
begin
  # Get disk capacity
  data, status_code, headers = api_instance.get_disk_capacity_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_disk_capacity_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_disk_usage

> <Array<GetCpu200ResponseInner>> get_disk_usage(opts)

Get disk usage

Get persistent disk usage for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get disk usage
  result = api_instance.get_disk_usage(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_disk_usage: #{e}"
end
```

#### Using the get_disk_usage_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_disk_usage_with_http_info(opts)

```ruby
begin
  # Get disk usage
  data, status_code, headers = api_instance.get_disk_usage_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_disk_usage_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_http_latency

> <Array<GetCpu200ResponseInner>> get_http_latency(opts)

Get HTTP latency

Get HTTP latency metrics for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx', # String | Service ID to query. When multiple service ids are provided, they are ORed together
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  host: 'example.com', # String | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together
  path: '/graphql', # String | The paths of HTTP requests to filter to. When multiple path query params are provided, they are ORed together
  quantile: 0.99, # Float | The quantile of latencies to fetch. When multiple quantile query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get HTTP latency
  result = api_instance.get_http_latency(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_http_latency: #{e}"
end
```

#### Using the get_http_latency_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_http_latency_with_http_info(opts)

```ruby
begin
  # Get HTTP latency
  data, status_code, headers = api_instance.get_http_latency_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_http_latency_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Service ID to query. When multiple service ids are provided, they are ORed together | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **host** | **String** | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together | [optional] |
| **path** | **String** | The paths of HTTP requests to filter to. When multiple path query params are provided, they are ORed together | [optional] |
| **quantile** | **Float** | The quantile of latencies to fetch. When multiple quantile query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_http_requests

> <Array<GetCpu200ResponseInner>> get_http_requests(opts)

Get HTTP request count

Get the HTTP request count for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx', # String | Service ID to query. When multiple service ids are provided, they are ORed together
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  host: 'example.com', # String | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together
  path: '/graphql', # String | The paths of HTTP requests to filter to. When multiple path query params are provided, they are ORed together
  aggregate_by: 'statusCode', # String | The field to aggregate by
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get HTTP request count
  result = api_instance.get_http_requests(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_http_requests: #{e}"
end
```

#### Using the get_http_requests_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_http_requests_with_http_info(opts)

```ruby
begin
  # Get HTTP request count
  data, status_code, headers = api_instance.get_http_requests_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_http_requests_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Service ID to query. When multiple service ids are provided, they are ORed together | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **host** | **String** | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together | [optional] |
| **path** | **String** | The paths of HTTP requests to filter to. When multiple path query params are provided, they are ORed together | [optional] |
| **aggregate_by** | **String** | The field to aggregate by | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_instance_count

> <Array<GetCpu200ResponseInner>> get_instance_count(opts)

Get instance count

Get the instance count for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get instance count
  result = api_instance.get_instance_count(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_instance_count: #{e}"
end
```

#### Using the get_instance_count_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_instance_count_with_http_info(opts)

```ruby
begin
  # Get instance count
  data, status_code, headers = api_instance.get_instance_count_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_instance_count_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_memory

> <Array<GetCpu200ResponseInner>> get_memory(opts)

Get memory usage

Get memory usage for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  instance: 'srv-xxxxx-yyyy', # String | Instance ID to query. When multiple instance ID query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get memory usage
  result = api_instance.get_memory(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_memory: #{e}"
end
```

#### Using the get_memory_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_memory_with_http_info(opts)

```ruby
begin
  # Get memory usage
  data, status_code, headers = api_instance.get_memory_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_memory_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **instance** | **String** | Instance ID to query. When multiple instance ID query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_memory_limit

> <Array<GetCpu200ResponseInner>> get_memory_limit(opts)

Get memory limit

Get the memory limit for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  instance: 'srv-xxxxx-yyyy', # String | Instance ID to query. When multiple instance ID query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get memory limit
  result = api_instance.get_memory_limit(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_memory_limit: #{e}"
end
```

#### Using the get_memory_limit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_memory_limit_with_http_info(opts)

```ruby
begin
  # Get memory limit
  data, status_code, headers = api_instance.get_memory_limit_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_memory_limit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **instance** | **String** | Instance ID to query. When multiple instance ID query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_memory_target

> <Array<GetCpu200ResponseInner>> get_memory_target(opts)

Get memory target

Get memory target for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx,dpg-xxxxx,red-xxxxx', # String | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  instance: 'srv-xxxxx-yyyy', # String | Instance ID to query. When multiple instance ID query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get memory target
  result = api_instance.get_memory_target(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_memory_target: #{e}"
end
```

#### Using the get_memory_target_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_memory_target_with_http_info(opts)

```ruby
begin
  # Get memory target
  data, status_code, headers = api_instance.get_memory_target_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_memory_target_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Resource ID to query. When multiple resource query params are provided, they are ORed together. Resources can be service ids, Postgres ids, or Redis ids | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **instance** | **String** | Instance ID to query. When multiple instance ID query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_owner_metrics_stream

> <GetOwnerMetricsStream200Response> get_owner_metrics_stream(owner_id)

Retrieve metrics stream

Returns metrics stream information for the specified workspace.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return metrics stream information for

begin
  # Retrieve metrics stream
  result = api_instance.get_owner_metrics_stream(owner_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_owner_metrics_stream: #{e}"
end
```

#### Using the get_owner_metrics_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetOwnerMetricsStream200Response>, Integer, Hash)> get_owner_metrics_stream_with_http_info(owner_id)

```ruby
begin
  # Retrieve metrics stream
  data, status_code, headers = api_instance.get_owner_metrics_stream_with_http_info(owner_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetOwnerMetricsStream200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_owner_metrics_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return metrics stream information for |  |

### Return type

[**GetOwnerMetricsStream200Response**](GetOwnerMetricsStream200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_postgres_database_size

> <Array<GetCpu200ResponseInner>> get_postgres_database_size(opts)

Get database size

Get the on-disk size of each database in a Postgres instance, in `bytes`. Returns one time series per database, labeled `resource` (the Postgres ID) and `databaseName`. The `postgres`, `template0` and `template1` databases are not included.  Compare the total with disk usage (`/metrics/disk-usage`) to see how much of the disk holds table and index data, as opposed to write-ahead log and other files. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx' # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
}

begin
  # Get database size
  result = api_instance.get_postgres_database_size(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_database_size: #{e}"
end
```

#### Using the get_postgres_database_size_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_postgres_database_size_with_http_info(opts)

```ruby
begin
  # Get database size
  data, status_code, headers = api_instance.get_postgres_database_size_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_database_size_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_postgres_load

> <Array<GetCpu200ResponseInner>> get_postgres_load(opts)

Get Postgres load

Get the average number of active sessions on a Postgres database over each step, by what each session was waiting on. A session that is running and not waiting counts as `CPU`. Load well above the database's CPU count means sessions are queuing, and load concentrated in one wait event, such as `Lock` or `IO`, shows where they wait.  Returns one time series per wait event, labeled `waitEventType` and `waitEvent` with Postgres's wait event names (for example `Lock` and `relation`, or `IO` and `DataFileRead`), in `unitless`. Sessions in all of the instance's databases are added together. An idle database returns no series. For a high availability database, only the primary is counted; pass a read replica's ID to get that replica's load. Query one Postgres ID at a time. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx' # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
}

begin
  # Get Postgres load
  result = api_instance.get_postgres_load(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_load: #{e}"
end
```

#### Using the get_postgres_load_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_postgres_load_with_http_info(opts)

```ruby
begin
  # Get Postgres load
  data, status_code, headers = api_instance.get_postgres_load_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_load_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_postgres_replication_slot_active

> <Array<GetCpu200ResponseInner>> get_postgres_replication_slot_active(opts)

Get logical replication slot activity

Get whether a client is connected to each logical replication slot of one Postgres database: `1` while connected, `0` otherwise. A slot that stays at `0` still keeps write-ahead log on disk; compare it with `/metrics/postgres-replication-slot-retained-wal`, which has no values for a slot Postgres has invalidated.  Returns one time series per slot, labeled `slotName`, in `unitless`. Temporary slots that Postgres creates to copy tables for a new subscription are not included. Query one Postgres ID at a time. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx' # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
}

begin
  # Get logical replication slot activity
  result = api_instance.get_postgres_replication_slot_active(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_replication_slot_active: #{e}"
end
```

#### Using the get_postgres_replication_slot_active_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_postgres_replication_slot_active_with_http_info(opts)

```ruby
begin
  # Get logical replication slot activity
  data, status_code, headers = api_instance.get_postgres_replication_slot_active_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_replication_slot_active_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_postgres_replication_slot_lag

> <Array<GetCpu200ResponseInner>> get_postgres_replication_slot_lag(opts)

Get logical replication slot lag

Get the bytes of write-ahead log (WAL) that each logical replication slot's client has not yet confirmed, for one Postgres database. A growing value means the client (for example, a change data capture tool) is falling behind or disconnected. Postgres keeps the WAL a slot still needs on disk, so a lagging slot grows disk usage.  A slot that Postgres has invalidated, for example after it kept more WAL than Postgres allows, keeps reporting lag but holds no disk, and its client cannot resume from it. Such a slot has no values in `/metrics/postgres-replication-slot-retained-wal`.  Returns one time series per slot, labeled `slotName`, in `bytes`. Temporary slots that Postgres creates to copy tables for a new subscription are not included. Query one Postgres ID at a time. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx' # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
}

begin
  # Get logical replication slot lag
  result = api_instance.get_postgres_replication_slot_lag(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_replication_slot_lag: #{e}"
end
```

#### Using the get_postgres_replication_slot_lag_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_postgres_replication_slot_lag_with_http_info(opts)

```ruby
begin
  # Get logical replication slot lag
  data, status_code, headers = api_instance.get_postgres_replication_slot_lag_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_replication_slot_lag_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_postgres_replication_slot_retained_wal

> <Array<GetCpu200ResponseInner>> get_postgres_replication_slot_retained_wal(opts)

Get logical replication slot retained WAL

Get the bytes of write-ahead log (WAL) each logical replication slot keeps on disk, for one Postgres database. Postgres cannot remove WAL that a slot still needs, so a slot whose client is disconnected or falling behind grows this value and the database's disk usage with it.  A slot that Postgres has invalidated, for example after it kept more WAL than Postgres allows, has no values here: it holds no disk, and its client cannot resume from it.  Returns one time series per slot, labeled `slotName`, in `bytes`. Temporary slots that Postgres creates to copy tables for a new subscription are not included. Query one Postgres ID at a time. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx' # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
}

begin
  # Get logical replication slot retained WAL
  result = api_instance.get_postgres_replication_slot_retained_wal(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_replication_slot_retained_wal: #{e}"
end
```

#### Using the get_postgres_replication_slot_retained_wal_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_postgres_replication_slot_retained_wal_with_http_info(opts)

```ruby
begin
  # Get logical replication slot retained WAL
  data, status_code, headers = api_instance.get_postgres_replication_slot_retained_wal_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_replication_slot_retained_wal_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_postgres_transaction_id_exhaustion

> <Array<GetCpu200ResponseInner>> get_postgres_transaction_id_exhaustion(opts)

Get transaction ID exhaustion

Get the age of the oldest unfrozen transaction ID in a Postgres instance, as a whole-number percentage of 2 billion transaction IDs. Postgres stops accepting writes at about 107, shortly before transaction ID wraparound. Vacuum freezes old rows to bring the value back down.  Returns one time series with no labels, in `unitless` percent, for the database with the oldest unfrozen transaction ID. Query one Postgres ID at a time. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx' # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
}

begin
  # Get transaction ID exhaustion
  result = api_instance.get_postgres_transaction_id_exhaustion(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_transaction_id_exhaustion: #{e}"
end
```

#### Using the get_postgres_transaction_id_exhaustion_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_postgres_transaction_id_exhaustion_with_http_info(opts)

```ruby
begin
  # Get transaction ID exhaustion
  data, status_code, headers = api_instance.get_postgres_transaction_id_exhaustion_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_transaction_id_exhaustion_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_postgres_transaction_id_exhaustion_limit

> <Array<GetCpu200ResponseInner>> get_postgres_transaction_id_exhaustion_limit(opts)

Get transaction ID exhaustion limit

Get the transaction ID exhaustion percentage at which Postgres forces an autovacuum to prevent wraparound (`autovacuum_freeze_max_age`), on the same scale as `/metrics/postgres-transaction-id-exhaustion`. Exhaustion that stays above this limit means vacuum is not keeping up.  Returns one time series with no labels, in `unitless` percent. Query one Postgres ID at a time. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx' # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
}

begin
  # Get transaction ID exhaustion limit
  result = api_instance.get_postgres_transaction_id_exhaustion_limit(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_transaction_id_exhaustion_limit: #{e}"
end
```

#### Using the get_postgres_transaction_id_exhaustion_limit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_postgres_transaction_id_exhaustion_limit_with_http_info(opts)

```ruby
begin
  # Get transaction ID exhaustion limit
  data, status_code, headers = api_instance.get_postgres_transaction_id_exhaustion_limit_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_postgres_transaction_id_exhaustion_limit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_replication_lag

> <Array<GetCpu200ResponseInner>> get_replication_lag(opts)

Get replica lag

Get the seconds each read replica of a Postgres database is behind its primary. Pass the primary's ID. Returns one time series per read replica, labeled `host` with the replica's ID. High availability standbys are not included. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'dpg-xxxxx', # String | Postgres ID to query. When multiple resource query params are provided, they are ORed together
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # Get replica lag
  result = api_instance.get_replication_lag(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_replication_lag: #{e}"
end
```

#### Using the get_replication_lag_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_replication_lag_with_http_info(opts)

```ruby
begin
  # Get replica lag
  data, status_code, headers = api_instance.get_replication_lag_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_replication_lag_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Postgres ID to query. When multiple resource query params are provided, they are ORed together | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_task_runs_completed

> <Array<GetCpu200ResponseInner>> get_task_runs_completed(aggregation_method, opts)

Get task runs completed count

Get the total number of task runs completed for one or more tasks. Optionally filter by state (succeeded/failed) or aggregate by state. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
aggregation_method = 'SUM' # String | How to combine the matching series. Render rejects requests without it. See Scripts/metrics-quirks.py.
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'wfl-xxxxx', # String | Workflow ID to query. A task ID returns zeros; counts for a workflow include its flow runs. See Scripts/metrics-quirks.py.
  state: 'succeeded', # String | The state of task runs to filter to. When multiple state query params are provided, they are ORed together
  aggregate_by: 'state' # String | The field to aggregate by
}

begin
  # Get task runs completed count
  result = api_instance.get_task_runs_completed(aggregation_method, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_task_runs_completed: #{e}"
end
```

#### Using the get_task_runs_completed_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_task_runs_completed_with_http_info(aggregation_method, opts)

```ruby
begin
  # Get task runs completed count
  data, status_code, headers = api_instance.get_task_runs_completed_with_http_info(aggregation_method, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_task_runs_completed_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **aggregation_method** | **String** | How to combine the matching series. Render rejects requests without it. See Scripts/metrics-quirks.py. |  |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Workflow ID to query. A task ID returns zeros; counts for a workflow include its flow runs. See Scripts/metrics-quirks.py. | [optional] |
| **state** | **String** | The state of task runs to filter to. When multiple state query params are provided, they are ORed together | [optional] |
| **aggregate_by** | **String** | The field to aggregate by | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_task_runs_queued

> <Array<GetCpu200ResponseInner>> get_task_runs_queued(aggregation_method, opts)

Get task runs queued count

Get the total number of task runs queued for one or more tasks. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
aggregation_method = 'SUM' # String | How to combine the matching series. Render rejects requests without it. See Scripts/metrics-quirks.py.
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'wfl-xxxxx' # String | Workflow ID to query. A task ID returns zeros; counts for a workflow include its flow runs. See Scripts/metrics-quirks.py.
}

begin
  # Get task runs queued count
  result = api_instance.get_task_runs_queued(aggregation_method, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_task_runs_queued: #{e}"
end
```

#### Using the get_task_runs_queued_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<GetCpu200ResponseInner>>, Integer, Hash)> get_task_runs_queued_with_http_info(aggregation_method, opts)

```ruby
begin
  # Get task runs queued count
  data, status_code, headers = api_instance.get_task_runs_queued_with_http_info(aggregation_method, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<GetCpu200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->get_task_runs_queued_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **aggregation_method** | **String** | How to combine the matching series. Render rejects requests without it. See Scripts/metrics-quirks.py. |  |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Workflow ID to query. A task ID returns zeros; counts for a workflow include its flow runs. See Scripts/metrics-quirks.py. | [optional] |

### Return type

[**Array&lt;GetCpu200ResponseInner&gt;**](GetCpu200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_application_filter_values

> <Array<ListApplicationFilterValues200ResponseInner>> list_application_filter_values(opts)

List queryable instance values

List instance values to filter by for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  resource: 'srv-xxxxx', # String | Service ID to query. When multiple service ids are provided, they are ORed together
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # List queryable instance values
  result = api_instance.list_application_filter_values(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->list_application_filter_values: #{e}"
end
```

#### Using the list_application_filter_values_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListApplicationFilterValues200ResponseInner>>, Integer, Hash)> list_application_filter_values_with_http_info(opts)

```ruby
begin
  # List queryable instance values
  data, status_code, headers = api_instance.list_application_filter_values_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListApplicationFilterValues200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->list_application_filter_values_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **resource** | **String** | Service ID to query. When multiple service ids are provided, they are ORed together | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;ListApplicationFilterValues200ResponseInner&gt;**](ListApplicationFilterValues200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_http_filter_values

> <Array<ListHttpFilterValues200ResponseInner>> list_http_filter_values(opts)

List queryable status codes and host values

List status codes and host values to filter by for one or more resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  resolution_seconds: 60, # Integer | The resolution of the returned data
  service: 'srv-xxxxx', # String | Service ID to query. The only resource parameter this endpoint accepts — it rejects `resource`. See Scripts/metrics-quirks.py.
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  host: 'example.com', # String | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together
  status_code: '200', # String | The status codes of HTTP requests to filter to. When multiple status code query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # List queryable status codes and host values
  result = api_instance.list_http_filter_values(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->list_http_filter_values: #{e}"
end
```

#### Using the list_http_filter_values_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListHttpFilterValues200ResponseInner>>, Integer, Hash)> list_http_filter_values_with_http_info(opts)

```ruby
begin
  # List queryable status codes and host values
  data, status_code, headers = api_instance.list_http_filter_values_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListHttpFilterValues200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->list_http_filter_values_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **resolution_seconds** | **Integer** | The resolution of the returned data | [optional][default to 60] |
| **service** | **String** | Service ID to query. The only resource parameter this endpoint accepts — it rejects &#x60;resource&#x60;. See Scripts/metrics-quirks.py. | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **host** | **String** | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together | [optional] |
| **status_code** | **String** | The status codes of HTTP requests to filter to. When multiple status code query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;ListHttpFilterValues200ResponseInner&gt;**](ListHttpFilterValues200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_path_filter_values

> Array&lt;String&gt; list_path_filter_values(opts)

List queryable paths

The path suggestions are based on the most recent 5000 log lines as filtered by the provided filters

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
opts = {
  resource: 'srv-xxxxx', # String | Service ID to query. When multiple service ids are provided, they are ORed together
  service: 'srv-xxxxx', # String | This parameter is deprecated. Please use `resource` instead
  project: 'prj-xxxxx', # String | The ID of a project to query. The query covers the resources in the project that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn't exist or that you can't access returns a 404.
  environment: 'evm-xxxxx', # String | The ID of an environment to query. The query covers the resources in the environment that you can view, so `resource` is optional when this is provided. If `resource` is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If `project` is also provided, the environment must belong to that project. An environment that doesn't exist or that you can't access returns a 404.
  host: 'example.com', # String | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together
  status_code: '200', # String | The status codes of HTTP requests to filter to. When multiple status code query params are provided, they are ORed together
  path: '/graphql', # String | The paths of HTTP requests to filter to. When multiple path query params are provided, they are ORed together
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # List queryable paths
  result = api_instance.list_path_filter_values(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->list_path_filter_values: #{e}"
end
```

#### Using the list_path_filter_values_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Array&lt;String&gt;, Integer, Hash)> list_path_filter_values_with_http_info(opts)

```ruby
begin
  # List queryable paths
  data, status_code, headers = api_instance.list_path_filter_values_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Array&lt;String&gt;
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->list_path_filter_values_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **resource** | **String** | Service ID to query. When multiple service ids are provided, they are ORed together | [optional] |
| **service** | **String** | This parameter is deprecated. Please use &#x60;resource&#x60; instead | [optional] |
| **project** | **String** | The ID of a project to query. The query covers the resources in the project that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the project. Only one project can be provided. A project that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **environment** | **String** | The ID of an environment to query. The query covers the resources in the environment that you can view, so &#x60;resource&#x60; is optional when this is provided. If &#x60;resource&#x60; is also provided, the query covers only those resources, and each must belong to the environment. Only one environment can be provided. If &#x60;project&#x60; is also provided, the environment must belong to that project. An environment that doesn&#39;t exist or that you can&#39;t access returns a 404. | [optional] |
| **host** | **String** | The hosts of HTTP requests to filter to. When multiple host query params are provided, they are ORed together | [optional] |
| **status_code** | **String** | The status codes of HTTP requests to filter to. When multiple status code query params are provided, they are ORed together | [optional] |
| **path** | **String** | The paths of HTTP requests to filter to. When multiple path query params are provided, they are ORed together | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

**Array&lt;String&gt;**

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## upsert_owner_metrics_stream

> <GetOwnerMetricsStream200Response> upsert_owner_metrics_stream(owner_id, upsert_owner_metrics_stream_request)

Create or update metrics stream

Creates or updates the metrics stream for the specified workspace.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MetricsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return metrics stream information for
upsert_owner_metrics_stream_request = RenderAPI::UpsertOwnerMetricsStreamRequest.new # UpsertOwnerMetricsStreamRequest | 

begin
  # Create or update metrics stream
  result = api_instance.upsert_owner_metrics_stream(owner_id, upsert_owner_metrics_stream_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->upsert_owner_metrics_stream: #{e}"
end
```

#### Using the upsert_owner_metrics_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetOwnerMetricsStream200Response>, Integer, Hash)> upsert_owner_metrics_stream_with_http_info(owner_id, upsert_owner_metrics_stream_request)

```ruby
begin
  # Create or update metrics stream
  data, status_code, headers = api_instance.upsert_owner_metrics_stream_with_http_info(owner_id, upsert_owner_metrics_stream_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetOwnerMetricsStream200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling MetricsApi->upsert_owner_metrics_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return metrics stream information for |  |
| **upsert_owner_metrics_stream_request** | [**UpsertOwnerMetricsStreamRequest**](UpsertOwnerMetricsStreamRequest.md) |  |  |

### Return type

[**GetOwnerMetricsStream200Response**](GetOwnerMetricsStream200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

