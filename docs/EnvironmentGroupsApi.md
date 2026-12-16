# RenderAPI::EnvironmentGroupsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_env_group**](EnvironmentGroupsApi.md#create_env_group) | **POST** /env-groups | Create environment group |
| [**delete_env_group**](EnvironmentGroupsApi.md#delete_env_group) | **DELETE** /env-groups/{envGroupId} | Delete environment group |
| [**delete_env_group_env_var**](EnvironmentGroupsApi.md#delete_env_group_env_var) | **DELETE** /env-groups/{envGroupId}/env-vars/{envVarKey} | Remove environment variable |
| [**delete_env_group_secret_file**](EnvironmentGroupsApi.md#delete_env_group_secret_file) | **DELETE** /env-groups/{envGroupId}/secret-files/{envVarKey} | Remove secret file |
| [**link_service_to_env_group**](EnvironmentGroupsApi.md#link_service_to_env_group) | **POST** /env-groups/{envGroupId}/services/{serviceId} | Link service |
| [**list_env_groups**](EnvironmentGroupsApi.md#list_env_groups) | **GET** /env-groups | List environment groups |
| [**retrieve_env_group**](EnvironmentGroupsApi.md#retrieve_env_group) | **GET** /env-groups/{envGroupId} | Retrieve environment group |
| [**retrieve_env_group_env_var**](EnvironmentGroupsApi.md#retrieve_env_group_env_var) | **GET** /env-groups/{envGroupId}/env-vars/{envVarKey} | Retrieve environment variable |
| [**retrieve_env_group_secret_file**](EnvironmentGroupsApi.md#retrieve_env_group_secret_file) | **GET** /env-groups/{envGroupId}/secret-files/{envVarKey} | Retrieve secret file |
| [**unlink_service_from_env_group**](EnvironmentGroupsApi.md#unlink_service_from_env_group) | **DELETE** /env-groups/{envGroupId}/services/{serviceId} | Unlink service |
| [**update_env_group**](EnvironmentGroupsApi.md#update_env_group) | **PATCH** /env-groups/{envGroupId} | Update environment group |
| [**update_env_group_env_var**](EnvironmentGroupsApi.md#update_env_group_env_var) | **PUT** /env-groups/{envGroupId}/env-vars/{envVarKey} | Add or update environment variable |
| [**update_env_group_secret_file**](EnvironmentGroupsApi.md#update_env_group_secret_file) | **PUT** /env-groups/{envGroupId}/secret-files/{envVarKey} | Add or update secret file |


## create_env_group

> <EnvGroup> create_env_group(env_group_post_input)

Create environment group

Create a new environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_post_input = RenderAPI::EnvGroupPOSTInput.new({name: 'name_example', owner_id: 'owner_id_example', env_vars: [RenderAPI::UpdateEnvVarsForServiceRequestInnerOneOf.new({key: 'key_example', value: 'value_example'})]}) # EnvGroupPOSTInput | 

begin
  # Create environment group
  result = api_instance.create_env_group(env_group_post_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->create_env_group: #{e}"
end
```

#### Using the create_env_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> create_env_group_with_http_info(env_group_post_input)

```ruby
begin
  # Create environment group
  data, status_code, headers = api_instance.create_env_group_with_http_info(env_group_post_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->create_env_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_post_input** | [**EnvGroupPOSTInput**](EnvGroupPOSTInput.md) |  |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_env_group

> delete_env_group(env_group_id)

Delete environment group

Delete the environment group with the provided ID, including all environment variables and secret files it contains.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | 

begin
  # Delete environment group
  api_instance.delete_env_group(env_group_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->delete_env_group: #{e}"
end
```

#### Using the delete_env_group_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_env_group_with_http_info(env_group_id)

```ruby
begin
  # Delete environment group
  data, status_code, headers = api_instance.delete_env_group_with_http_info(env_group_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->delete_env_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_env_group_env_var

> delete_env_group_env_var(env_group_id, env_var_key)

Remove environment variable

Remove a particular environment variable from a particular environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | 
env_var_key = 'env_var_key_example' # String | The name of the environment variable

begin
  # Remove environment variable
  api_instance.delete_env_group_env_var(env_group_id, env_var_key)
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->delete_env_group_env_var: #{e}"
end
```

#### Using the delete_env_group_env_var_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_env_group_env_var_with_http_info(env_group_id, env_var_key)

```ruby
begin
  # Remove environment variable
  data, status_code, headers = api_instance.delete_env_group_env_var_with_http_info(env_group_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->delete_env_group_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** |  |  |
| **env_var_key** | **String** | The name of the environment variable |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_env_group_secret_file

> delete_env_group_secret_file(env_group_id, env_var_key)

Remove secret file

Remove a particular secret file from a particular environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group
env_var_key = 'env_var_key_example' # String | The name of the secret file

begin
  # Remove secret file
  api_instance.delete_env_group_secret_file(env_group_id, env_var_key)
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->delete_env_group_secret_file: #{e}"
end
```

#### Using the delete_env_group_secret_file_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_env_group_secret_file_with_http_info(env_group_id, env_var_key)

```ruby
begin
  # Remove secret file
  data, status_code, headers = api_instance.delete_env_group_secret_file_with_http_info(env_group_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->delete_env_group_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |
| **env_var_key** | **String** | The name of the secret file |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## link_service_to_env_group

> <EnvGroup> link_service_to_env_group(env_group_id, service_id)

Link service

Link a particular service to a particular environment group.  The linked service will have access to the environment variables and secret files in the group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group
service_id = 'service_id_example' # String | The ID of the service

begin
  # Link service
  result = api_instance.link_service_to_env_group(env_group_id, service_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->link_service_to_env_group: #{e}"
end
```

#### Using the link_service_to_env_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> link_service_to_env_group_with_http_info(env_group_id, service_id)

```ruby
begin
  # Link service
  data, status_code, headers = api_instance.link_service_to_env_group_with_http_info(env_group_id, service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->link_service_to_env_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |
| **service_id** | **String** | The ID of the service |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_env_groups

> <Array<EnvGroupWithCursor>> list_env_groups(opts)

List environment groups

List environment groups matching the provided filters. If no filters are provided, all environment groups are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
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
  # List environment groups
  result = api_instance.list_env_groups(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->list_env_groups: #{e}"
end
```

#### Using the list_env_groups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<EnvGroupWithCursor>>, Integer, Hash)> list_env_groups_with_http_info(opts)

```ruby
begin
  # List environment groups
  data, status_code, headers = api_instance.list_env_groups_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<EnvGroupWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->list_env_groups_with_http_info: #{e}"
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
| **environment_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources that belong to an environment | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;EnvGroupWithCursor&gt;**](EnvGroupWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_env_group

> <EnvGroup> retrieve_env_group(env_group_id)

Retrieve environment group

Retrieve an environment group by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group

begin
  # Retrieve environment group
  result = api_instance.retrieve_env_group(env_group_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->retrieve_env_group: #{e}"
end
```

#### Using the retrieve_env_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> retrieve_env_group_with_http_info(env_group_id)

```ruby
begin
  # Retrieve environment group
  data, status_code, headers = api_instance.retrieve_env_group_with_http_info(env_group_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->retrieve_env_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_env_group_env_var

> <EnvVar> retrieve_env_group_env_var(env_group_id, env_var_key)

Retrieve environment variable

Retrieve a particular environment variable in a particular environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group
env_var_key = 'env_var_key_example' # String | The name of the environment variable

begin
  # Retrieve environment variable
  result = api_instance.retrieve_env_group_env_var(env_group_id, env_var_key)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->retrieve_env_group_env_var: #{e}"
end
```

#### Using the retrieve_env_group_env_var_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvVar>, Integer, Hash)> retrieve_env_group_env_var_with_http_info(env_group_id, env_var_key)

```ruby
begin
  # Retrieve environment variable
  data, status_code, headers = api_instance.retrieve_env_group_env_var_with_http_info(env_group_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvVar>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->retrieve_env_group_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |
| **env_var_key** | **String** | The name of the environment variable |  |

### Return type

[**EnvVar**](EnvVar.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_env_group_secret_file

> <SecretFile> retrieve_env_group_secret_file(env_group_id, env_var_key)

Retrieve secret file

Retrieve a particular secret file in a particular environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group
env_var_key = 'env_var_key_example' # String | The name of the secret file

begin
  # Retrieve secret file
  result = api_instance.retrieve_env_group_secret_file(env_group_id, env_var_key)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->retrieve_env_group_secret_file: #{e}"
end
```

#### Using the retrieve_env_group_secret_file_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SecretFile>, Integer, Hash)> retrieve_env_group_secret_file_with_http_info(env_group_id, env_var_key)

```ruby
begin
  # Retrieve secret file
  data, status_code, headers = api_instance.retrieve_env_group_secret_file_with_http_info(env_group_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SecretFile>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->retrieve_env_group_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |
| **env_var_key** | **String** | The name of the secret file |  |

### Return type

[**SecretFile**](SecretFile.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## unlink_service_from_env_group

> <EnvGroup> unlink_service_from_env_group(env_group_id, service_id)

Unlink service

Unlink a particular service from a particular environment group.  The service will lose access to the environment variables and secret files in the group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | 
service_id = 'service_id_example' # String | 

begin
  # Unlink service
  result = api_instance.unlink_service_from_env_group(env_group_id, service_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->unlink_service_from_env_group: #{e}"
end
```

#### Using the unlink_service_from_env_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> unlink_service_from_env_group_with_http_info(env_group_id, service_id)

```ruby
begin
  # Unlink service
  data, status_code, headers = api_instance.unlink_service_from_env_group_with_http_info(env_group_id, service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->unlink_service_from_env_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** |  |  |
| **service_id** | **String** |  |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_env_group

> <EnvGroup> update_env_group(env_group_id, env_group_patch_input)

Update environment group

Update the attributes of an environment group.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | 
env_group_patch_input = RenderAPI::EnvGroupPATCHInput.new({name: 'name_example'}) # EnvGroupPATCHInput | 

begin
  # Update environment group
  result = api_instance.update_env_group(env_group_id, env_group_patch_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->update_env_group: #{e}"
end
```

#### Using the update_env_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> update_env_group_with_http_info(env_group_id, env_group_patch_input)

```ruby
begin
  # Update environment group
  data, status_code, headers = api_instance.update_env_group_with_http_info(env_group_id, env_group_patch_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->update_env_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** |  |  |
| **env_group_patch_input** | [**EnvGroupPATCHInput**](EnvGroupPATCHInput.md) |  |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_env_group_env_var

> <EnvGroup> update_env_group_env_var(env_group_id, env_var_key, add_update_env_var_input)

Add or update environment variable

Add or update a particular environment variable in a particular environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group
env_var_key = 'env_var_key_example' # String | The name of the environment variable
add_update_env_var_input = RenderAPI::EnvVarGenerateValue.new({generate_value: false}) # AddUpdateEnvVarInput | 

begin
  # Add or update environment variable
  result = api_instance.update_env_group_env_var(env_group_id, env_var_key, add_update_env_var_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->update_env_group_env_var: #{e}"
end
```

#### Using the update_env_group_env_var_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> update_env_group_env_var_with_http_info(env_group_id, env_var_key, add_update_env_var_input)

```ruby
begin
  # Add or update environment variable
  data, status_code, headers = api_instance.update_env_group_env_var_with_http_info(env_group_id, env_var_key, add_update_env_var_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->update_env_group_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |
| **env_var_key** | **String** | The name of the environment variable |  |
| **add_update_env_var_input** | [**AddUpdateEnvVarInput**](AddUpdateEnvVarInput.md) |  |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_env_group_secret_file

> <EnvGroup> update_env_group_secret_file(env_group_id, env_var_key, update_env_group_secret_file_request)

Add or update secret file

Add or update a particular secret file in an particular environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EnvironmentGroupsApi.new
env_group_id = 'env_group_id_example' # String | 
env_var_key = 'env_var_key_example' # String | 
update_env_group_secret_file_request = RenderAPI::UpdateEnvGroupSecretFileRequest.new # UpdateEnvGroupSecretFileRequest | 

begin
  # Add or update secret file
  result = api_instance.update_env_group_secret_file(env_group_id, env_var_key, update_env_group_secret_file_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->update_env_group_secret_file: #{e}"
end
```

#### Using the update_env_group_secret_file_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> update_env_group_secret_file_with_http_info(env_group_id, env_var_key, update_env_group_secret_file_request)

```ruby
begin
  # Add or update secret file
  data, status_code, headers = api_instance.update_env_group_secret_file_with_http_info(env_group_id, env_var_key, update_env_group_secret_file_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling EnvironmentGroupsApi->update_env_group_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **env_group_id** | **String** |  |  |
| **env_var_key** | **String** |  |  |
| **update_env_group_secret_file_request** | [**UpdateEnvGroupSecretFileRequest**](UpdateEnvGroupSecretFileRequest.md) |  |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

