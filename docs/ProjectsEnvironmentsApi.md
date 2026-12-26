# RenderAPI::ProjectsEnvironmentsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_resources_to_environment**](ProjectsEnvironmentsApi.md#add_resources_to_environment) | **POST** /environments/{environmentId}/resources | Add resources to environment |
| [**create_environment**](ProjectsEnvironmentsApi.md#create_environment) | **POST** /environments | Create environment |
| [**create_project**](ProjectsEnvironmentsApi.md#create_project) | **POST** /projects | Create project |
| [**delete_environment**](ProjectsEnvironmentsApi.md#delete_environment) | **DELETE** /environments/{environmentId} | Delete environment |
| [**delete_project**](ProjectsEnvironmentsApi.md#delete_project) | **DELETE** /projects/{projectId} | Delete project |
| [**list_environments**](ProjectsEnvironmentsApi.md#list_environments) | **GET** /environments | List environments |
| [**list_projects**](ProjectsEnvironmentsApi.md#list_projects) | **GET** /projects | List projects |
| [**remove_resources_from_environment**](ProjectsEnvironmentsApi.md#remove_resources_from_environment) | **DELETE** /environments/{environmentId}/resources | Remove resources from environment |
| [**retrieve_environment**](ProjectsEnvironmentsApi.md#retrieve_environment) | **GET** /environments/{environmentId} | Retrieve environment |
| [**retrieve_project**](ProjectsEnvironmentsApi.md#retrieve_project) | **GET** /projects/{projectId} | Retrieve Project |
| [**update_environment**](ProjectsEnvironmentsApi.md#update_environment) | **PATCH** /environments/{environmentId} | Update environment |
| [**update_project**](ProjectsEnvironmentsApi.md#update_project) | **PATCH** /projects/{projectId} | Update project |


## add_resources_to_environment

> <Environment> add_resources_to_environment(environment_id, environment_resources_post_input)

Add resources to environment

Add resources to the environment with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
environment_id = 'environment_id_example' # String | 
environment_resources_post_input = RenderAPI::EnvironmentResourcesPOSTInput.new({resource_ids: ['resource_ids_example']}) # EnvironmentResourcesPOSTInput | 

begin
  # Add resources to environment
  result = api_instance.add_resources_to_environment(environment_id, environment_resources_post_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->add_resources_to_environment: #{e}"
end
```

#### Using the add_resources_to_environment_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Environment>, Integer, Hash)> add_resources_to_environment_with_http_info(environment_id, environment_resources_post_input)

```ruby
begin
  # Add resources to environment
  data, status_code, headers = api_instance.add_resources_to_environment_with_http_info(environment_id, environment_resources_post_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Environment>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->add_resources_to_environment_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **environment_id** | **String** |  |  |
| **environment_resources_post_input** | [**EnvironmentResourcesPOSTInput**](EnvironmentResourcesPOSTInput.md) |  |  |

### Return type

[**Environment**](Environment.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_environment

> <Environment> create_environment(environment_post_input)

Create environment

Create a new environment belonging to the project with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
environment_post_input = RenderAPI::EnvironmentPOSTInput.new({name: 'name_example', project_id: 'project_id_example'}) # EnvironmentPOSTInput | 

begin
  # Create environment
  result = api_instance.create_environment(environment_post_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->create_environment: #{e}"
end
```

#### Using the create_environment_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Environment>, Integer, Hash)> create_environment_with_http_info(environment_post_input)

```ruby
begin
  # Create environment
  data, status_code, headers = api_instance.create_environment_with_http_info(environment_post_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Environment>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->create_environment_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **environment_post_input** | [**EnvironmentPOSTInput**](EnvironmentPOSTInput.md) |  |  |

### Return type

[**Environment**](Environment.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_project

> <Project> create_project(project_post_input)

Create project

Create a new project. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
project_post_input = RenderAPI::ProjectPOSTInput.new({name: 'name_example', owner_id: 'owner_id_example', environments: [RenderAPI::ProjectPOSTEnvironmentInput.new({name: 'name_example'})]}) # ProjectPOSTInput | 

begin
  # Create project
  result = api_instance.create_project(project_post_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->create_project: #{e}"
end
```

#### Using the create_project_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Project>, Integer, Hash)> create_project_with_http_info(project_post_input)

```ruby
begin
  # Create project
  data, status_code, headers = api_instance.create_project_with_http_info(project_post_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Project>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->create_project_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **project_post_input** | [**ProjectPOSTInput**](ProjectPOSTInput.md) |  |  |

### Return type

[**Project**](Project.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_environment

> delete_environment(environment_id)

Delete environment

Delete the environment with the provided ID.  Requires the environment to be empty (i.e., it must contain no services or other resources). Otherwise, deletion fails with a `409` response.  A project's last environment can't be deleted: deletion fails with a `409` response. Delete the project instead.  To delete a non-empty environment, do one of the following: - First move or delete all contained services and other resources. - Delete the environment in the [Render Dashboard](https://dashboard.render.com). 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
environment_id = 'environment_id_example' # String | 

begin
  # Delete environment
  api_instance.delete_environment(environment_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->delete_environment: #{e}"
end
```

#### Using the delete_environment_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_environment_with_http_info(environment_id)

```ruby
begin
  # Delete environment
  data, status_code, headers = api_instance.delete_environment_with_http_info(environment_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->delete_environment_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **environment_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_project

> delete_project(project_id)

Delete project

Delete the project with the provided ID.  Requires _all_ of the project's environments to be empty (i.e., they must contain no services or other resources). Otherwise, deletion fails with a `409` response.  To delete a non-empty project, do one of the following: - First move or delete all contained services and other resources. - Delete the project in the [Render Dashboard](https://dashboard.render.com). 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
project_id = 'project_id_example' # String | 

begin
  # Delete project
  api_instance.delete_project(project_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->delete_project: #{e}"
end
```

#### Using the delete_project_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_project_with_http_info(project_id)

```ruby
begin
  # Delete project
  data, status_code, headers = api_instance.delete_project_with_http_info(project_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->delete_project_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **project_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_environments

> <Array<EnvironmentWithCursor>> list_environments(project_id, opts)

List environments

List a particular project's environments matching the provided filters. If no filters are provided, all environments are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
project_id = ['inner_example'] # Array<String> | Filter for resources that belong to a project
opts = {
  name: ['inner_example'], # Array<String> | Filter by name
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for resources created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp)
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  environment_id: ['inner_example'], # Array<String> | Filter for resources that belong to an environment
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List environments
  result = api_instance.list_environments(project_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->list_environments: #{e}"
end
```

#### Using the list_environments_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<EnvironmentWithCursor>>, Integer, Hash)> list_environments_with_http_info(project_id, opts)

```ruby
begin
  # List environments
  data, status_code, headers = api_instance.list_environments_with_http_info(project_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<EnvironmentWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->list_environments_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **project_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources that belong to a project |  |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **created_before** | **Time** | Filter for resources created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for resources created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **environment_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources that belong to an environment | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;EnvironmentWithCursor&gt;**](EnvironmentWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_projects

> <Array<ProjectWithCursor>> list_projects(opts)

List projects

List projects matching the provided filters. If no filters are provided, all projects are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
opts = {
  name: ['inner_example'], # Array<String> | Filter by name
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for resources created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp)
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List projects
  result = api_instance.list_projects(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->list_projects: #{e}"
end
```

#### Using the list_projects_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ProjectWithCursor>>, Integer, Hash)> list_projects_with_http_info(opts)

```ruby
begin
  # List projects
  data, status_code, headers = api_instance.list_projects_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ProjectWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->list_projects_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **created_before** | **Time** | Filter for resources created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for resources created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;ProjectWithCursor&gt;**](ProjectWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## remove_resources_from_environment

> remove_resources_from_environment(environment_id, resource_ids)

Remove resources from environment

Remove resources from the environment with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
environment_id = 'environment_id_example' # String | 
resource_ids = ['inner_example'] # Array<String> | 

begin
  # Remove resources from environment
  api_instance.remove_resources_from_environment(environment_id, resource_ids)
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->remove_resources_from_environment: #{e}"
end
```

#### Using the remove_resources_from_environment_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> remove_resources_from_environment_with_http_info(environment_id, resource_ids)

```ruby
begin
  # Remove resources from environment
  data, status_code, headers = api_instance.remove_resources_from_environment_with_http_info(environment_id, resource_ids)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->remove_resources_from_environment_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **environment_id** | **String** |  |  |
| **resource_ids** | [**Array&lt;String&gt;**](String.md) |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_environment

> <Environment> retrieve_environment(environment_id)

Retrieve environment

Retrieve the environment with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
environment_id = 'environment_id_example' # String | 

begin
  # Retrieve environment
  result = api_instance.retrieve_environment(environment_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->retrieve_environment: #{e}"
end
```

#### Using the retrieve_environment_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Environment>, Integer, Hash)> retrieve_environment_with_http_info(environment_id)

```ruby
begin
  # Retrieve environment
  data, status_code, headers = api_instance.retrieve_environment_with_http_info(environment_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Environment>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->retrieve_environment_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **environment_id** | **String** |  |  |

### Return type

[**Environment**](Environment.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_project

> <Project> retrieve_project(project_id)

Retrieve Project

Retrieve the project with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
project_id = 'project_id_example' # String | 

begin
  # Retrieve Project
  result = api_instance.retrieve_project(project_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->retrieve_project: #{e}"
end
```

#### Using the retrieve_project_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Project>, Integer, Hash)> retrieve_project_with_http_info(project_id)

```ruby
begin
  # Retrieve Project
  data, status_code, headers = api_instance.retrieve_project_with_http_info(project_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Project>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->retrieve_project_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **project_id** | **String** |  |  |

### Return type

[**Project**](Project.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_environment

> <Environment> update_environment(environment_id, environment_patch_input)

Update environment

Update the details of the environment with the provided ID.  Enabling environment protection or network isolation requires Pro or higher (Professional or higher on legacy pricing). Requests that fail this plan check return `403`. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
environment_id = 'environment_id_example' # String | 
environment_patch_input = RenderAPI::EnvironmentPATCHInput.new # EnvironmentPATCHInput | 

begin
  # Update environment
  result = api_instance.update_environment(environment_id, environment_patch_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->update_environment: #{e}"
end
```

#### Using the update_environment_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Environment>, Integer, Hash)> update_environment_with_http_info(environment_id, environment_patch_input)

```ruby
begin
  # Update environment
  data, status_code, headers = api_instance.update_environment_with_http_info(environment_id, environment_patch_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Environment>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->update_environment_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **environment_id** | **String** |  |  |
| **environment_patch_input** | [**EnvironmentPATCHInput**](EnvironmentPATCHInput.md) |  |  |

### Return type

[**Environment**](Environment.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_project

> <Project> update_project(project_id, project_patch_input)

Update project

Update the details of a project.  To update the details of a particular _environment_ in the project, instead use the [Update environment](https://api-docs.render.com/reference/update-environment) endpoint. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ProjectsEnvironmentsApi.new
project_id = 'project_id_example' # String | 
project_patch_input = RenderAPI::ProjectPATCHInput.new # ProjectPATCHInput | 

begin
  # Update project
  result = api_instance.update_project(project_id, project_patch_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->update_project: #{e}"
end
```

#### Using the update_project_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Project>, Integer, Hash)> update_project_with_http_info(project_id, project_patch_input)

```ruby
begin
  # Update project
  data, status_code, headers = api_instance.update_project_with_http_info(project_id, project_patch_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Project>
rescue RenderAPI::ApiError => e
  puts "Error when calling ProjectsEnvironmentsApi->update_project_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **project_id** | **String** |  |  |
| **project_patch_input** | [**ProjectPATCHInput**](ProjectPATCHInput.md) |  |  |

### Return type

[**Project**](Project.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

