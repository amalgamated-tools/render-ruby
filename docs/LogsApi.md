# RenderAPI::LogsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**delete_owner_log_stream**](LogsApi.md#delete_owner_log_stream) | **DELETE** /logs/streams/owner/{ownerId} | Delete log stream |
| [**delete_resource_log_stream**](LogsApi.md#delete_resource_log_stream) | **DELETE** /logs/streams/resource/{resourceId} | Delete log stream override |
| [**get_owner_log_stream**](LogsApi.md#get_owner_log_stream) | **GET** /logs/streams/owner/{ownerId} | Retrieve log stream |
| [**get_resource_log_stream**](LogsApi.md#get_resource_log_stream) | **GET** /logs/streams/resource/{resourceId} | Retrieve log stream override |
| [**list_logs**](LogsApi.md#list_logs) | **GET** /logs | List logs |
| [**list_logs_values**](LogsApi.md#list_logs_values) | **GET** /logs/values | List log label values |
| [**list_resource_log_streams**](LogsApi.md#list_resource_log_streams) | **GET** /logs/streams/resource | List log stream overrides |
| [**subscribe_logs**](LogsApi.md#subscribe_logs) | **GET** /logs/subscribe | Subscribe to new logs |
| [**update_owner_log_stream**](LogsApi.md#update_owner_log_stream) | **PUT** /logs/streams/owner/{ownerId} | Update log stream |
| [**update_resource_log_stream**](LogsApi.md#update_resource_log_stream) | **PUT** /logs/streams/resource/{resourceId} | Update log stream override |


## delete_owner_log_stream

> delete_owner_log_stream(owner_id)

Delete log stream

Removes the log stream for the specified workspace.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to delete the log stream for

begin
  # Delete log stream
  api_instance.delete_owner_log_stream(owner_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->delete_owner_log_stream: #{e}"
end
```

#### Using the delete_owner_log_stream_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_owner_log_stream_with_http_info(owner_id)

```ruby
begin
  # Delete log stream
  data, status_code, headers = api_instance.delete_owner_log_stream_with_http_info(owner_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->delete_owner_log_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to delete the log stream for |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_resource_log_stream

> delete_resource_log_stream(resource_id)

Delete log stream override

Removes the log stream override for the specified resource. After deletion, the resource will use the workspace's default log stream setting.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
resource_id = 'resource_id_example' # String | The ID of the resource (server, cron job, postgres, or redis) whose log streams should be returned

begin
  # Delete log stream override
  api_instance.delete_resource_log_stream(resource_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->delete_resource_log_stream: #{e}"
end
```

#### Using the delete_resource_log_stream_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_resource_log_stream_with_http_info(resource_id)

```ruby
begin
  # Delete log stream override
  data, status_code, headers = api_instance.delete_resource_log_stream_with_http_info(resource_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->delete_resource_log_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **resource_id** | **String** | The ID of the resource (server, cron job, postgres, or redis) whose log streams should be returned |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_owner_log_stream

> <GetOwnerLogStream200Response> get_owner_log_stream(owner_id)

Retrieve log stream

Returns log stream information for the specified workspace.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return log stream information for

begin
  # Retrieve log stream
  result = api_instance.get_owner_log_stream(owner_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->get_owner_log_stream: #{e}"
end
```

#### Using the get_owner_log_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetOwnerLogStream200Response>, Integer, Hash)> get_owner_log_stream_with_http_info(owner_id)

```ruby
begin
  # Retrieve log stream
  data, status_code, headers = api_instance.get_owner_log_stream_with_http_info(owner_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetOwnerLogStream200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->get_owner_log_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return log stream information for |  |

### Return type

[**GetOwnerLogStream200Response**](GetOwnerLogStream200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_resource_log_stream

> <ListResourceLogStreams200ResponseInner> get_resource_log_stream(resource_id)

Retrieve log stream override

Returns log stream override information for the specified resource. A log stream override takes precedence over a workspace's default log stream.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
resource_id = 'resource_id_example' # String | The ID of the resource (server, cron job, postgres, or redis) to return log stream override information for

begin
  # Retrieve log stream override
  result = api_instance.get_resource_log_stream(resource_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->get_resource_log_stream: #{e}"
end
```

#### Using the get_resource_log_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListResourceLogStreams200ResponseInner>, Integer, Hash)> get_resource_log_stream_with_http_info(resource_id)

```ruby
begin
  # Retrieve log stream override
  data, status_code, headers = api_instance.get_resource_log_stream_with_http_info(resource_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListResourceLogStreams200ResponseInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->get_resource_log_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **resource_id** | **String** | The ID of the resource (server, cron job, postgres, or redis) to return log stream override information for |  |

### Return type

[**ListResourceLogStreams200ResponseInner**](ListResourceLogStreams200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_logs

> <ListLogs200Response> list_logs(owner_id, opts)

List logs

List logs matching the provided filters. Logs are paginated by start and end timestamps. There are more logs to fetch if `hasMore` is true in the response. Provide the `nextStartTime` and `nextEndTime` timestamps as the `startTime` and `endTime` query parameters to fetch the next page of logs.  You can query for logs across multiple resources, but all resources must be in the same region and belong to the same owner. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return logs for
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  direction: 'forward', # String | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range. 
  resource: ['inner_example'], # Array<String> | Filter logs by their resource. A resource is the id of a server, cronjob, job, postgres, redis, workflow, or sandbox group. Required unless `project` is provided.
  project: 'project_example', # String | The ID of a project to return logs for. The query covers the project's services, cron jobs, Postgres databases, and Key Value instances. Combine with `resource` to narrow the query to specific resources in the project.
  environment: 'environment_example', # String | The ID of an environment in the project to return logs for. Requires `project`.
  region: 'region_example', # String | The region to return logs for, such as `oregon`. Requires `project`. Required when the project's or environment's resources are in more than one region.
  instance: ['inner_example'], # Array<String> | Filter logs by the instance they were emitted from. An instance is the id of a specific running server.
  host: ['inner_example'], # Array<String> | Filter request logs by their host. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  status_code: ['inner_example'], # Array<String> | Filter request logs by their status code. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  method: ['inner_example'], # Array<String> | Filter request logs by their requests method. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  task: ['inner_example'], # Array<String> | Filter logs by their task(s)
  task_run: ['inner_example'], # Array<String> | Filter logs by their task run id(s)
  sandbox: ['inner_example'], # Array<String> | Filter logs by sandbox ID.
  build: ['inner_example'], # Array<String> | Filter logs by build ID, such as a service build or a sandbox image build.
  level: ['inner_example'], # Array<String> | Filter logs by their severity level. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  type: ['inner_example'], # Array<String> | Filter logs by their type. Types include `app` for application logs, `request` for request logs, and `build` for build logs. You can find the full set of types available for a query by using the `GET /logs/values` endpoint.
  text: ['inner_example'], # Array<String> | Filter by the text of the logs. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  path: ['inner_example'], # Array<String> | Filter request logs by their path. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List logs
  result = api_instance.list_logs(owner_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->list_logs: #{e}"
end
```

#### Using the list_logs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListLogs200Response>, Integer, Hash)> list_logs_with_http_info(owner_id, opts)

```ruby
begin
  # List logs
  data, status_code, headers = api_instance.list_logs_with_http_info(owner_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListLogs200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->list_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return logs for |  |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **direction** | **String** | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range.  | [optional][default to &#39;backward&#39;] |
| **resource** | [**Array&lt;String&gt;**](String.md) | Filter logs by their resource. A resource is the id of a server, cronjob, job, postgres, redis, workflow, or sandbox group. Required unless &#x60;project&#x60; is provided. | [optional] |
| **project** | **String** | The ID of a project to return logs for. The query covers the project&#39;s services, cron jobs, Postgres databases, and Key Value instances. Combine with &#x60;resource&#x60; to narrow the query to specific resources in the project. | [optional] |
| **environment** | **String** | The ID of an environment in the project to return logs for. Requires &#x60;project&#x60;. | [optional] |
| **region** | **String** | The region to return logs for, such as &#x60;oregon&#x60;. Requires &#x60;project&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region. | [optional] |
| **instance** | [**Array&lt;String&gt;**](String.md) | Filter logs by the instance they were emitted from. An instance is the id of a specific running server. | [optional] |
| **host** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their host. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **status_code** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their status code. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **method** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their requests method. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **task** | [**Array&lt;String&gt;**](String.md) | Filter logs by their task(s) | [optional] |
| **task_run** | [**Array&lt;String&gt;**](String.md) | Filter logs by their task run id(s) | [optional] |
| **sandbox** | [**Array&lt;String&gt;**](String.md) | Filter logs by sandbox ID. | [optional] |
| **build** | [**Array&lt;String&gt;**](String.md) | Filter logs by build ID, such as a service build or a sandbox image build. | [optional] |
| **level** | [**Array&lt;String&gt;**](String.md) | Filter logs by their severity level. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **type** | [**Array&lt;String&gt;**](String.md) | Filter logs by their type. Types include &#x60;app&#x60; for application logs, &#x60;request&#x60; for request logs, and &#x60;build&#x60; for build logs. You can find the full set of types available for a query by using the &#x60;GET /logs/values&#x60; endpoint. | [optional] |
| **text** | [**Array&lt;String&gt;**](String.md) | Filter by the text of the logs. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **path** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their path. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**ListLogs200Response**](ListLogs200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_logs_values

> Array&lt;String&gt; list_logs_values(owner_id, label, opts)

List log label values

List all values for a given log label in the logs matching the provided filters.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return log label values for
label = 'instance' # String | The label to query logs for
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  direction: 'forward', # String | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range. 
  resource: ['inner_example'], # Array<String> | Filter logs by their resource. A resource is the id of a server, cronjob, job, postgres, redis, workflow, or sandbox group. Required unless `project` is provided.
  project: 'project_example', # String | The ID of a project to return logs for. The query covers the project's services, cron jobs, Postgres databases, and Key Value instances. Combine with `resource` to narrow the query to specific resources in the project.
  environment: 'environment_example', # String | The ID of an environment in the project to return logs for. Requires `project`.
  region: 'region_example', # String | The region to return logs for, such as `oregon`. Requires `project`. Required when the project's or environment's resources are in more than one region.
  instance: ['inner_example'], # Array<String> | Filter logs by the instance they were emitted from. An instance is the id of a specific running server.
  host: ['inner_example'], # Array<String> | Filter request logs by their host. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  status_code: ['inner_example'], # Array<String> | Filter request logs by their status code. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  method: ['inner_example'], # Array<String> | Filter request logs by their requests method. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  task: ['inner_example'], # Array<String> | Filter logs by their task(s)
  task_run: ['inner_example'], # Array<String> | Filter logs by their task run id(s)
  sandbox: ['inner_example'], # Array<String> | Filter logs by sandbox ID.
  build: ['inner_example'], # Array<String> | Filter logs by build ID, such as a service build or a sandbox image build.
  level: ['inner_example'], # Array<String> | Filter logs by their severity level. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  type: ['inner_example'], # Array<String> | Filter logs by their type. Types include `app` for application logs, `request` for request logs, and `build` for build logs. You can find the full set of types available for a query by using the `GET /logs/values` endpoint.
  text: ['inner_example'], # Array<String> | Filter by the text of the logs. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  path: ['inner_example'], # Array<String> | Filter request logs by their path. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List log label values
  result = api_instance.list_logs_values(owner_id, label, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->list_logs_values: #{e}"
end
```

#### Using the list_logs_values_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Array&lt;String&gt;, Integer, Hash)> list_logs_values_with_http_info(owner_id, label, opts)

```ruby
begin
  # List log label values
  data, status_code, headers = api_instance.list_logs_values_with_http_info(owner_id, label, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Array&lt;String&gt;
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->list_logs_values_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return log label values for |  |
| **label** | **String** | The label to query logs for |  |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **direction** | **String** | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range.  | [optional][default to &#39;backward&#39;] |
| **resource** | [**Array&lt;String&gt;**](String.md) | Filter logs by their resource. A resource is the id of a server, cronjob, job, postgres, redis, workflow, or sandbox group. Required unless &#x60;project&#x60; is provided. | [optional] |
| **project** | **String** | The ID of a project to return logs for. The query covers the project&#39;s services, cron jobs, Postgres databases, and Key Value instances. Combine with &#x60;resource&#x60; to narrow the query to specific resources in the project. | [optional] |
| **environment** | **String** | The ID of an environment in the project to return logs for. Requires &#x60;project&#x60;. | [optional] |
| **region** | **String** | The region to return logs for, such as &#x60;oregon&#x60;. Requires &#x60;project&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region. | [optional] |
| **instance** | [**Array&lt;String&gt;**](String.md) | Filter logs by the instance they were emitted from. An instance is the id of a specific running server. | [optional] |
| **host** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their host. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **status_code** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their status code. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **method** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their requests method. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **task** | [**Array&lt;String&gt;**](String.md) | Filter logs by their task(s) | [optional] |
| **task_run** | [**Array&lt;String&gt;**](String.md) | Filter logs by their task run id(s) | [optional] |
| **sandbox** | [**Array&lt;String&gt;**](String.md) | Filter logs by sandbox ID. | [optional] |
| **build** | [**Array&lt;String&gt;**](String.md) | Filter logs by build ID, such as a service build or a sandbox image build. | [optional] |
| **level** | [**Array&lt;String&gt;**](String.md) | Filter logs by their severity level. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **type** | [**Array&lt;String&gt;**](String.md) | Filter logs by their type. Types include &#x60;app&#x60; for application logs, &#x60;request&#x60; for request logs, and &#x60;build&#x60; for build logs. You can find the full set of types available for a query by using the &#x60;GET /logs/values&#x60; endpoint. | [optional] |
| **text** | [**Array&lt;String&gt;**](String.md) | Filter by the text of the logs. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **path** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their path. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

**Array&lt;String&gt;**

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_resource_log_streams

> <Array<ListResourceLogStreams200ResponseInner>> list_resource_log_streams(opts)

List log stream overrides

Lists log stream overrides for the provided workspace that match the provided filters. These overrides take precedence over the workspace's default log stream.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
opts = {
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  log_stream_id: ['inner_example'], # Array<String> | Filter log streams by their id.
  resource_id: ['inner_example'], # Array<String> | IDs of resources (server, cron job, postgres, or redis) to filter by
  setting: ['send'], # Array<String> | Filter log streams by their setting.
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List log stream overrides
  result = api_instance.list_resource_log_streams(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->list_resource_log_streams: #{e}"
end
```

#### Using the list_resource_log_streams_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListResourceLogStreams200ResponseInner>>, Integer, Hash)> list_resource_log_streams_with_http_info(opts)

```ruby
begin
  # List log stream overrides
  data, status_code, headers = api_instance.list_resource_log_streams_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListResourceLogStreams200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->list_resource_log_streams_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **log_stream_id** | [**Array&lt;String&gt;**](String.md) | Filter log streams by their id. | [optional] |
| **resource_id** | [**Array&lt;String&gt;**](String.md) | IDs of resources (server, cron job, postgres, or redis) to filter by | [optional] |
| **setting** | [**Array&lt;String&gt;**](String.md) | Filter log streams by their setting. | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;ListResourceLogStreams200ResponseInner&gt;**](ListResourceLogStreams200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## subscribe_logs

> subscribe_logs(owner_id, opts)

Subscribe to new logs

Open a websocket connection to subscribe to logs matching the provided filters. Logs are streamed in real-time as they are generated.  You can query for logs across multiple resources, but all resources must be in the same region and belong to the same owner. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return logs for
opts = {
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  direction: 'forward', # String | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range. 
  resource: ['inner_example'], # Array<String> | Filter logs by their resource. A resource is the id of a server, cronjob, job, postgres, redis, workflow, or sandbox group. Required unless `project` is provided.
  project: 'project_example', # String | The ID of a project to return logs for. The query covers the project's services, cron jobs, Postgres databases, and Key Value instances. Combine with `resource` to narrow the query to specific resources in the project.
  environment: 'environment_example', # String | The ID of an environment in the project to return logs for. Requires `project`.
  region: 'region_example', # String | The region to return logs for, such as `oregon`. Requires `project`. Required when the project's or environment's resources are in more than one region.
  instance: ['inner_example'], # Array<String> | Filter logs by the instance they were emitted from. An instance is the id of a specific running server.
  host: ['inner_example'], # Array<String> | Filter request logs by their host. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  status_code: ['inner_example'], # Array<String> | Filter request logs by their status code. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  method: ['inner_example'], # Array<String> | Filter request logs by their requests method. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  task: ['inner_example'], # Array<String> | Filter logs by their task(s)
  task_run: ['inner_example'], # Array<String> | Filter logs by their task run id(s)
  sandbox: ['inner_example'], # Array<String> | Filter logs by sandbox ID.
  build: ['inner_example'], # Array<String> | Filter logs by build ID, such as a service build or a sandbox image build.
  level: ['inner_example'], # Array<String> | Filter logs by their severity level. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  type: ['inner_example'], # Array<String> | Filter logs by their type. Types include `app` for application logs, `request` for request logs, and `build` for build logs. You can find the full set of types available for a query by using the `GET /logs/values` endpoint.
  text: ['inner_example'], # Array<String> | Filter by the text of the logs. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  path: ['inner_example'], # Array<String> | Filter request logs by their path. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported.
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # Subscribe to new logs
  api_instance.subscribe_logs(owner_id, opts)
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->subscribe_logs: #{e}"
end
```

#### Using the subscribe_logs_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> subscribe_logs_with_http_info(owner_id, opts)

```ruby
begin
  # Subscribe to new logs
  data, status_code, headers = api_instance.subscribe_logs_with_http_info(owner_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->subscribe_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return logs for |  |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **direction** | **String** | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range.  | [optional][default to &#39;backward&#39;] |
| **resource** | [**Array&lt;String&gt;**](String.md) | Filter logs by their resource. A resource is the id of a server, cronjob, job, postgres, redis, workflow, or sandbox group. Required unless &#x60;project&#x60; is provided. | [optional] |
| **project** | **String** | The ID of a project to return logs for. The query covers the project&#39;s services, cron jobs, Postgres databases, and Key Value instances. Combine with &#x60;resource&#x60; to narrow the query to specific resources in the project. | [optional] |
| **environment** | **String** | The ID of an environment in the project to return logs for. Requires &#x60;project&#x60;. | [optional] |
| **region** | **String** | The region to return logs for, such as &#x60;oregon&#x60;. Requires &#x60;project&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region. | [optional] |
| **instance** | [**Array&lt;String&gt;**](String.md) | Filter logs by the instance they were emitted from. An instance is the id of a specific running server. | [optional] |
| **host** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their host. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **status_code** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their status code. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **method** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their requests method. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **task** | [**Array&lt;String&gt;**](String.md) | Filter logs by their task(s) | [optional] |
| **task_run** | [**Array&lt;String&gt;**](String.md) | Filter logs by their task run id(s) | [optional] |
| **sandbox** | [**Array&lt;String&gt;**](String.md) | Filter logs by sandbox ID. | [optional] |
| **build** | [**Array&lt;String&gt;**](String.md) | Filter logs by build ID, such as a service build or a sandbox image build. | [optional] |
| **level** | [**Array&lt;String&gt;**](String.md) | Filter logs by their severity level. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **type** | [**Array&lt;String&gt;**](String.md) | Filter logs by their type. Types include &#x60;app&#x60; for application logs, &#x60;request&#x60; for request logs, and &#x60;build&#x60; for build logs. You can find the full set of types available for a query by using the &#x60;GET /logs/values&#x60; endpoint. | [optional] |
| **text** | [**Array&lt;String&gt;**](String.md) | Filter by the text of the logs. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **path** | [**Array&lt;String&gt;**](String.md) | Filter request logs by their path. [Wildcards and regex](https://render.com/docs/logging#wildcards-and-regular-expressions) are supported. | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_owner_log_stream

> <GetOwnerLogStream200Response> update_owner_log_stream(owner_id, update_owner_log_stream_request)

Update log stream

Updates log stream information for the specified workspace. All logs for resources owned by this workspace will be sent to this log stream unless overridden by individual resources.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to update log stream information for
update_owner_log_stream_request = RenderAPI::UpdateOwnerLogStreamRequest.new({preview: 'send'}) # UpdateOwnerLogStreamRequest | 

begin
  # Update log stream
  result = api_instance.update_owner_log_stream(owner_id, update_owner_log_stream_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->update_owner_log_stream: #{e}"
end
```

#### Using the update_owner_log_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetOwnerLogStream200Response>, Integer, Hash)> update_owner_log_stream_with_http_info(owner_id, update_owner_log_stream_request)

```ruby
begin
  # Update log stream
  data, status_code, headers = api_instance.update_owner_log_stream_with_http_info(owner_id, update_owner_log_stream_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetOwnerLogStream200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->update_owner_log_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to update log stream information for |  |
| **update_owner_log_stream_request** | [**UpdateOwnerLogStreamRequest**](UpdateOwnerLogStreamRequest.md) |  |  |

### Return type

[**GetOwnerLogStream200Response**](GetOwnerLogStream200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_resource_log_stream

> <ListResourceLogStreams200ResponseInner> update_resource_log_stream(resource_id, update_resource_log_stream_request)

Update log stream override

Updates log stream override information for the specified resource. A log stream override takes precedence over a workspace's default log stream.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::LogsApi.new
resource_id = 'resource_id_example' # String | The ID of the resource (server, cron job, postgres, or redis) to update log stream override information for
update_resource_log_stream_request = RenderAPI::UpdateResourceLogStreamRequest.new({setting: 'send'}) # UpdateResourceLogStreamRequest | 

begin
  # Update log stream override
  result = api_instance.update_resource_log_stream(resource_id, update_resource_log_stream_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->update_resource_log_stream: #{e}"
end
```

#### Using the update_resource_log_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListResourceLogStreams200ResponseInner>, Integer, Hash)> update_resource_log_stream_with_http_info(resource_id, update_resource_log_stream_request)

```ruby
begin
  # Update log stream override
  data, status_code, headers = api_instance.update_resource_log_stream_with_http_info(resource_id, update_resource_log_stream_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListResourceLogStreams200ResponseInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling LogsApi->update_resource_log_stream_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **resource_id** | **String** | The ID of the resource (server, cron job, postgres, or redis) to update log stream override information for |  |
| **update_resource_log_stream_request** | [**UpdateResourceLogStreamRequest**](UpdateResourceLogStreamRequest.md) |  |  |

### Return type

[**ListResourceLogStreams200ResponseInner**](ListResourceLogStreams200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

