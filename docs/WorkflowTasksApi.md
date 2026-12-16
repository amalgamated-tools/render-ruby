# RenderAPI::WorkflowTasksApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_task_run**](WorkflowTasksApi.md#cancel_task_run) | **DELETE** /task-runs/{taskRunId} | Cancel task run |
| [**create_task**](WorkflowTasksApi.md#create_task) | **POST** /task-runs | Run task |
| [**get_task**](WorkflowTasksApi.md#get_task) | **GET** /tasks/{taskId} | Retrieve task |
| [**get_task_run**](WorkflowTasksApi.md#get_task_run) | **GET** /task-runs/{taskRunId} | Retrieve task run |
| [**list_task_runs**](WorkflowTasksApi.md#list_task_runs) | **GET** /task-runs | List task runs |
| [**list_tasks**](WorkflowTasksApi.md#list_tasks) | **GET** /tasks | List tasks |
| [**stream_task_runs_events**](WorkflowTasksApi.md#stream_task_runs_events) | **GET** /task-runs/events | Stream realtime events (SSE) |


## cancel_task_run

> cancel_task_run(task_run_id)

Cancel task run

Cancel a running task run with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowTasksApi.new
task_run_id = 'task_run_id_example' # String | The ID of the task run

begin
  # Cancel task run
  api_instance.cancel_task_run(task_run_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->cancel_task_run: #{e}"
end
```

#### Using the cancel_task_run_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> cancel_task_run_with_http_info(task_run_id)

```ruby
begin
  # Cancel task run
  data, status_code, headers = api_instance.cancel_task_run_with_http_info(task_run_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->cancel_task_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_run_id** | **String** | The ID of the task run |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_task

> <CreateTask202Response> create_task(create_task_request)

Run task

Kicks off a run of the workflow task with the provided ID, passing the provided input data.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowTasksApi.new
create_task_request = RenderAPI::CreateTaskRequest.new({task: 'my-workflow-slug/my-task, my-workflow-slug/my-task:SHA123', input: 3.56}) # CreateTaskRequest | 

begin
  # Run task
  result = api_instance.create_task(create_task_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->create_task: #{e}"
end
```

#### Using the create_task_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateTask202Response>, Integer, Hash)> create_task_with_http_info(create_task_request)

```ruby
begin
  # Run task
  data, status_code, headers = api_instance.create_task_with_http_info(create_task_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateTask202Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->create_task_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_task_request** | [**CreateTaskRequest**](CreateTaskRequest.md) |  |  |

### Return type

[**CreateTask202Response**](CreateTask202Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_task

> <GetTask200Response> get_task(task_id)

Retrieve task

Retrieve the workflow task with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowTasksApi.new
task_id = 'task_id_example' # String | The ID of the task

begin
  # Retrieve task
  result = api_instance.get_task(task_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->get_task: #{e}"
end
```

#### Using the get_task_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetTask200Response>, Integer, Hash)> get_task_with_http_info(task_id)

```ruby
begin
  # Retrieve task
  data, status_code, headers = api_instance.get_task_with_http_info(task_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetTask200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->get_task_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** | The ID of the task |  |

### Return type

[**GetTask200Response**](GetTask200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_task_run

> <CreateTask202Response> get_task_run(task_run_id)

Retrieve task run

Retrieve the workflow task run with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowTasksApi.new
task_run_id = 'task_run_id_example' # String | The ID of the task run

begin
  # Retrieve task run
  result = api_instance.get_task_run(task_run_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->get_task_run: #{e}"
end
```

#### Using the get_task_run_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateTask202Response>, Integer, Hash)> get_task_run_with_http_info(task_run_id)

```ruby
begin
  # Retrieve task run
  data, status_code, headers = api_instance.get_task_run_with_http_info(task_run_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateTask202Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->get_task_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_run_id** | **String** | The ID of the task run |  |

### Return type

[**CreateTask202Response**](CreateTask202Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_task_runs

> <Array<TaskRunWithCursor>> list_task_runs(opts)

List task runs

List task runs that match the provided filters. If no filters are provided, all task runs accessible by the authenticated user are returned.  `project` and `environment` return task runs from the workflows in that project or environment. Other filters narrow the result further: a `workflowId` outside the project is rejected, and a `workflowId` or `taskSlug` that names a workflow outside the environment matches nothing. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowTasksApi.new
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  task_slug: ['inner_example'], # Array<String> | An array of task slugs in the format workflow-slug/task-name. An optional version can be appended (workflow-slug/task-name:version). If no version is provided, the latest version is used.
  root_task_run_id: ['inner_example'], # Array<String> | An array of root task run IDs to filter on
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  workflow_version_id: ['inner_example'], # Array<String> | An array of workflow version IDs
  workflow_id: ['inner_example'], # Array<String> | An array of workflow IDs
  project: 'prj-d0hp8fs9c44c73a6f1qg', # String | The ID of a project. Returns only task runs from workflows in this project.
  environment: 'evm-d0hp8fs9c44c73a6f1qg', # String | The ID of an environment. Returns only task runs from workflows in this environment.
  region: 'oregon' # String | The region to query when querying by `project` or `environment`. Required when the project's or environment's resources are in more than one region
}

begin
  # List task runs
  result = api_instance.list_task_runs(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->list_task_runs: #{e}"
end
```

#### Using the list_task_runs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<TaskRunWithCursor>>, Integer, Hash)> list_task_runs_with_http_info(opts)

```ruby
begin
  # List task runs
  data, status_code, headers = api_instance.list_task_runs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<TaskRunWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->list_task_runs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **task_slug** | [**Array&lt;String&gt;**](String.md) | An array of task slugs in the format workflow-slug/task-name. An optional version can be appended (workflow-slug/task-name:version). If no version is provided, the latest version is used. | [optional] |
| **root_task_run_id** | [**Array&lt;String&gt;**](String.md) | An array of root task run IDs to filter on | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **workflow_version_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow version IDs | [optional] |
| **workflow_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow IDs | [optional] |
| **project** | **String** | The ID of a project. Returns only task runs from workflows in this project. | [optional] |
| **environment** | **String** | The ID of an environment. Returns only task runs from workflows in this environment. | [optional] |
| **region** | **String** | The region to query when querying by &#x60;project&#x60; or &#x60;environment&#x60;. Required when the project&#39;s or environment&#39;s resources are in more than one region | [optional] |

### Return type

[**Array&lt;TaskRunWithCursor&gt;**](TaskRunWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_tasks

> <Array<TaskWithCursor>> list_tasks(opts)

List tasks

List workflow tasks that match the provided filters. If no filters are provided, all task definitions accessible by the authenticated user are returned.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowTasksApi.new
opts = {
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  task_slug: ['inner_example'], # Array<String> | An array of task slugs in the format workflow-slug/task-name. An optional version can be appended (workflow-slug/task-name:version). If no version is provided, the latest version is used.
  workflow_version_id: ['inner_example'], # Array<String> | An array of workflow version IDs
  workflow_id: ['inner_example'], # Array<String> | An array of workflow IDs
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List tasks
  result = api_instance.list_tasks(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->list_tasks: #{e}"
end
```

#### Using the list_tasks_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<TaskWithCursor>>, Integer, Hash)> list_tasks_with_http_info(opts)

```ruby
begin
  # List tasks
  data, status_code, headers = api_instance.list_tasks_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<TaskWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->list_tasks_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **task_slug** | [**Array&lt;String&gt;**](String.md) | An array of task slugs in the format workflow-slug/task-name. An optional version can be appended (workflow-slug/task-name:version). If no version is provided, the latest version is used. | [optional] |
| **workflow_version_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow version IDs | [optional] |
| **workflow_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow IDs | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;TaskWithCursor&gt;**](TaskWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## stream_task_runs_events

> String stream_task_runs_events(task_run_ids, opts)

Stream realtime events (SSE)

Establishes a unidirectional event stream. The server sends events as lines formatted per the SSE spec. Clients should set `Accept: text/event-stream` and keep the connection open.  The server sends a `task.completed` event whenever a requested task run reaches any terminal state (`completed`, `failed`, or `canceled`). The `status` field of the payload indicates which state was reached.  The server automatically closes the stream in the following cases:  - All requested task runs have reached a terminal state. - The stream has not sent any events for 30 minutes.  For tasks with a timeout higher than 30 minutes, waiting clients should fall back to polling with the [Retrieve task run](https://api-docs.render.com/reference/gettaskrun) endpoint. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowTasksApi.new
task_run_ids = ['inner_example'] # Array<String> | Filter to a subset of task run IDs.
opts = {
  accept: 'text/event-stream' # String | Must be `text/event-stream`.
}

begin
  # Stream realtime events (SSE)
  result = api_instance.stream_task_runs_events(task_run_ids, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->stream_task_runs_events: #{e}"
end
```

#### Using the stream_task_runs_events_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> stream_task_runs_events_with_http_info(task_run_ids, opts)

```ruby
begin
  # Stream realtime events (SSE)
  data, status_code, headers = api_instance.stream_task_runs_events_with_http_info(task_run_ids, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowTasksApi->stream_task_runs_events_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_run_ids** | [**Array&lt;String&gt;**](String.md) | Filter to a subset of task run IDs. |  |
| **accept** | **String** | Must be &#x60;text/event-stream&#x60;. | [optional] |

### Return type

**String**

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/event-stream, application/json

