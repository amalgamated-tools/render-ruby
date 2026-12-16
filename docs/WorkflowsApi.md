# RenderAPI::WorkflowsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_workflow**](WorkflowsApi.md#create_workflow) | **POST** /workflows | Create a workflow |
| [**create_workflow_version**](WorkflowsApi.md#create_workflow_version) | **POST** /workflowversions | Deploy a workflow version |
| [**delete_workflow**](WorkflowsApi.md#delete_workflow) | **DELETE** /workflows/{workflowId} | Delete workflow |
| [**get_workflow**](WorkflowsApi.md#get_workflow) | **GET** /workflows/{workflowId} | Retrieve workflow |
| [**get_workflow_version**](WorkflowsApi.md#get_workflow_version) | **GET** /workflowversions/{workflowVersionId} | Retrieve workflow version |
| [**list_workflow_versions**](WorkflowsApi.md#list_workflow_versions) | **GET** /workflowversions | List workflow versions |
| [**list_workflows**](WorkflowsApi.md#list_workflows) | **GET** /workflows | List workflows |
| [**update_workflow**](WorkflowsApi.md#update_workflow) | **PATCH** /workflows/{workflowId} | Update workflow |


## create_workflow

> <CreateWorkflow201Response> create_workflow(create_workflow_request)

Create a workflow

Create a new workflow service with the specified configuration.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
create_workflow_request = RenderAPI::CreateWorkflowRequest.new({name: 'name_example', owner_id: 'owner_id_example', build_config: RenderAPI::CreateWorkflowRequestBuildConfig.new({build_command: 'build_command_example', repo: 'repo_example', runtime: 'elixir'}), run_command: 'run_command_example', region: 'frankfurt'}) # CreateWorkflowRequest | 

begin
  # Create a workflow
  result = api_instance.create_workflow(create_workflow_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->create_workflow: #{e}"
end
```

#### Using the create_workflow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWorkflow201Response>, Integer, Hash)> create_workflow_with_http_info(create_workflow_request)

```ruby
begin
  # Create a workflow
  data, status_code, headers = api_instance.create_workflow_with_http_info(create_workflow_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWorkflow201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->create_workflow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_workflow_request** | [**CreateWorkflowRequest**](CreateWorkflowRequest.md) |  |  |

### Return type

[**CreateWorkflow201Response**](CreateWorkflow201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_workflow_version

> <CreateWorkflowVersion201Response> create_workflow_version(create_workflow_version_request)

Deploy a workflow version

Creates and deploys a new version of a workflow.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
create_workflow_version_request = RenderAPI::CreateWorkflowVersionRequest.new({workflow_id: 'workflow_id_example'}) # CreateWorkflowVersionRequest | 

begin
  # Deploy a workflow version
  result = api_instance.create_workflow_version(create_workflow_version_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->create_workflow_version: #{e}"
end
```

#### Using the create_workflow_version_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWorkflowVersion201Response>, Integer, Hash)> create_workflow_version_with_http_info(create_workflow_version_request)

```ruby
begin
  # Deploy a workflow version
  data, status_code, headers = api_instance.create_workflow_version_with_http_info(create_workflow_version_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWorkflowVersion201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->create_workflow_version_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_workflow_version_request** | [**CreateWorkflowVersionRequest**](CreateWorkflowVersionRequest.md) |  |  |

### Return type

[**CreateWorkflowVersion201Response**](CreateWorkflowVersion201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_workflow

> delete_workflow(workflow_id)

Delete workflow

Delete the workflow service with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
workflow_id = 'workflow_id_example' # String | The ID of the workflow

begin
  # Delete workflow
  api_instance.delete_workflow(workflow_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->delete_workflow: #{e}"
end
```

#### Using the delete_workflow_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_workflow_with_http_info(workflow_id)

```ruby
begin
  # Delete workflow
  data, status_code, headers = api_instance.delete_workflow_with_http_info(workflow_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->delete_workflow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **workflow_id** | **String** | The ID of the workflow |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_workflow

> <CreateWorkflow201Response> get_workflow(workflow_id)

Retrieve workflow

Retrieve the workflow service with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
workflow_id = 'workflow_id_example' # String | The ID of the workflow

begin
  # Retrieve workflow
  result = api_instance.get_workflow(workflow_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->get_workflow: #{e}"
end
```

#### Using the get_workflow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWorkflow201Response>, Integer, Hash)> get_workflow_with_http_info(workflow_id)

```ruby
begin
  # Retrieve workflow
  data, status_code, headers = api_instance.get_workflow_with_http_info(workflow_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWorkflow201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->get_workflow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **workflow_id** | **String** | The ID of the workflow |  |

### Return type

[**CreateWorkflow201Response**](CreateWorkflow201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_workflow_version

> <CreateWorkflowVersion201Response> get_workflow_version(workflow_version_id)

Retrieve workflow version

Retrieve the specific workflow service version with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
workflow_version_id = 'workflow_version_id_example' # String | The ID of the workflow version

begin
  # Retrieve workflow version
  result = api_instance.get_workflow_version(workflow_version_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->get_workflow_version: #{e}"
end
```

#### Using the get_workflow_version_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWorkflowVersion201Response>, Integer, Hash)> get_workflow_version_with_http_info(workflow_version_id)

```ruby
begin
  # Retrieve workflow version
  data, status_code, headers = api_instance.get_workflow_version_with_http_info(workflow_version_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWorkflowVersion201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->get_workflow_version_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **workflow_version_id** | **String** | The ID of the workflow version |  |

### Return type

[**CreateWorkflowVersion201Response**](CreateWorkflowVersion201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_workflow_versions

> <Array<WorkflowVersionWithCursor>> list_workflow_versions(opts)

List workflow versions

List known versions of the workflow service with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
opts = {
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  workflow_id: ['inner_example'], # Array<String> | The IDs of the workflows to return resources for
  workflow_version_id: ['inner_example'], # Array<String> | The IDs of the workflow versions to return resources for
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List workflow versions
  result = api_instance.list_workflow_versions(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->list_workflow_versions: #{e}"
end
```

#### Using the list_workflow_versions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<WorkflowVersionWithCursor>>, Integer, Hash)> list_workflow_versions_with_http_info(opts)

```ruby
begin
  # List workflow versions
  data, status_code, headers = api_instance.list_workflow_versions_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<WorkflowVersionWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->list_workflow_versions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **workflow_id** | [**Array&lt;String&gt;**](String.md) | The IDs of the workflows to return resources for | [optional] |
| **workflow_version_id** | [**Array&lt;String&gt;**](String.md) | The IDs of the workflow versions to return resources for | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;WorkflowVersionWithCursor&gt;**](WorkflowVersionWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_workflows

> <Array<WorkflowWithCursor>> list_workflows(opts)

List workflows

List workflows that match the provided filters. If no filters are provided, all workflows accessible by the authenticated user are returned.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
opts = {
  name: ['inner_example'], # Array<String> | Filter by name
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  workflow_id: ['inner_example'], # Array<String> | The IDs of the workflows to return resources for
  environment_id: ['inner_example'], # Array<String> | Filter for resources that belong to an environment
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List workflows
  result = api_instance.list_workflows(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->list_workflows: #{e}"
end
```

#### Using the list_workflows_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<WorkflowWithCursor>>, Integer, Hash)> list_workflows_with_http_info(opts)

```ruby
begin
  # List workflows
  data, status_code, headers = api_instance.list_workflows_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<WorkflowWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->list_workflows_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **workflow_id** | [**Array&lt;String&gt;**](String.md) | The IDs of the workflows to return resources for | [optional] |
| **environment_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources that belong to an environment | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;WorkflowWithCursor&gt;**](WorkflowWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_workflow

> <CreateWorkflow201Response> update_workflow(workflow_id, update_workflow_request)

Update workflow

Update the workflow service with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowsApi.new
workflow_id = 'workflow_id_example' # String | The ID of the workflow
update_workflow_request = RenderAPI::UpdateWorkflowRequest.new # UpdateWorkflowRequest | 

begin
  # Update workflow
  result = api_instance.update_workflow(workflow_id, update_workflow_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->update_workflow: #{e}"
end
```

#### Using the update_workflow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWorkflow201Response>, Integer, Hash)> update_workflow_with_http_info(workflow_id, update_workflow_request)

```ruby
begin
  # Update workflow
  data, status_code, headers = api_instance.update_workflow_with_http_info(workflow_id, update_workflow_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWorkflow201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowsApi->update_workflow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **workflow_id** | **String** | The ID of the workflow |  |
| **update_workflow_request** | [**UpdateWorkflowRequest**](UpdateWorkflowRequest.md) |  |  |

### Return type

[**CreateWorkflow201Response**](CreateWorkflow201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

