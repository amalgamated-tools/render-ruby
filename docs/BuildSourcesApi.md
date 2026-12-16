# RenderAPI::BuildSourcesApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_or_update_build_source_secret_file**](BuildSourcesApi.md#add_or_update_build_source_secret_file) | **PUT** /build-sources/{buildSourceId}/secret-files/{envVarKey} | Add or update secret file |
| [**create_build_source**](BuildSourcesApi.md#create_build_source) | **POST** /build-sources | Create a build source |
| [**delete_build_source**](BuildSourcesApi.md#delete_build_source) | **DELETE** /build-sources/{buildSourceId} | Delete a build source |
| [**delete_build_source_env_var**](BuildSourcesApi.md#delete_build_source_env_var) | **DELETE** /build-sources/{buildSourceId}/env-vars/{envVarKey} | Delete environment variable |
| [**delete_build_source_secret_file**](BuildSourcesApi.md#delete_build_source_secret_file) | **DELETE** /build-sources/{buildSourceId}/secret-files/{envVarKey} | Delete secret file |
| [**get_build_source**](BuildSourcesApi.md#get_build_source) | **GET** /build-sources/{buildSourceId} | Retrieve a build source |
| [**get_env_vars_for_build_source**](BuildSourcesApi.md#get_env_vars_for_build_source) | **GET** /build-sources/{buildSourceId}/env-vars | List environment variables |
| [**link_env_group_to_build_source**](BuildSourcesApi.md#link_env_group_to_build_source) | **POST** /build-sources/{buildSourceId}/env-groups/{envGroupId} | Link environment group |
| [**link_services_to_build_source**](BuildSourcesApi.md#link_services_to_build_source) | **POST** /build-sources/{buildSourceId}/services | Link services |
| [**list_build_sources**](BuildSourcesApi.md#list_build_sources) | **GET** /build-sources | List build sources |
| [**list_builds_in_build_source**](BuildSourcesApi.md#list_builds_in_build_source) | **GET** /build-sources/{buildSourceId}/builds | List builds in a build source |
| [**list_secret_files_for_build_source**](BuildSourcesApi.md#list_secret_files_for_build_source) | **GET** /build-sources/{buildSourceId}/secret-files | List secret files |
| [**retrieve_build_source_build**](BuildSourcesApi.md#retrieve_build_source_build) | **GET** /build-sources/{buildSourceId}/builds/{buildId} | Retrieve a build |
| [**retrieve_build_source_env_var**](BuildSourcesApi.md#retrieve_build_source_env_var) | **GET** /build-sources/{buildSourceId}/env-vars/{envVarKey} | Retrieve environment variable |
| [**retrieve_build_source_secret_file**](BuildSourcesApi.md#retrieve_build_source_secret_file) | **GET** /build-sources/{buildSourceId}/secret-files/{envVarKey} | Retrieve secret file |
| [**trigger_build_source_build**](BuildSourcesApi.md#trigger_build_source_build) | **POST** /build-sources/{buildSourceId}/builds | Trigger a build |
| [**unlink_env_group_from_build_source**](BuildSourcesApi.md#unlink_env_group_from_build_source) | **DELETE** /build-sources/{buildSourceId}/env-groups/{envGroupId} | Unlink environment group |
| [**update_build_source**](BuildSourcesApi.md#update_build_source) | **PATCH** /build-sources/{buildSourceId} | Update a build source |
| [**update_build_source_env_var**](BuildSourcesApi.md#update_build_source_env_var) | **PUT** /build-sources/{buildSourceId}/env-vars/{envVarKey} | Add or update environment variable |
| [**update_env_vars_for_build_source**](BuildSourcesApi.md#update_env_vars_for_build_source) | **PUT** /build-sources/{buildSourceId}/env-vars | Update environment variables |
| [**update_secret_files_for_build_source**](BuildSourcesApi.md#update_secret_files_for_build_source) | **PUT** /build-sources/{buildSourceId}/secret-files | Update secret files |


## add_or_update_build_source_secret_file

> <SecretFile> add_or_update_build_source_secret_file(build_source_id, env_var_key, add_or_update_secret_file_request)

Add or update secret file

Add or update a particular secret file for a particular build source.  This only applies to secret files set directly on the build source, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_var_key = 'env_var_key_example' # String | The file name of the secret file
add_or_update_secret_file_request = RenderAPI::AddOrUpdateSecretFileRequest.new # AddOrUpdateSecretFileRequest | 

begin
  # Add or update secret file
  result = api_instance.add_or_update_build_source_secret_file(build_source_id, env_var_key, add_or_update_secret_file_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->add_or_update_build_source_secret_file: #{e}"
end
```

#### Using the add_or_update_build_source_secret_file_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SecretFile>, Integer, Hash)> add_or_update_build_source_secret_file_with_http_info(build_source_id, env_var_key, add_or_update_secret_file_request)

```ruby
begin
  # Add or update secret file
  data, status_code, headers = api_instance.add_or_update_build_source_secret_file_with_http_info(build_source_id, env_var_key, add_or_update_secret_file_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SecretFile>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->add_or_update_build_source_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_var_key** | **String** | The file name of the secret file |  |
| **add_or_update_secret_file_request** | [**AddOrUpdateSecretFileRequest**](AddOrUpdateSecretFileRequest.md) |  |  |

### Return type

[**SecretFile**](SecretFile.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_build_source

> <ListBuildSources200ResponseInnerBuildSource> create_build_source(create_build_source_request)

Create a build source

Create a build source that can be linked to one or more services in the same workspace.  Exactly one of `git` or `image` must be set: - `git`: the build source is git-backed. The code is built in    the requested `region` (defaults to `oregon`). - `image`: the build source is image-backed. It points at an   existing image in an external registry; no build is performed.  `envVars`, `secretFiles`, and `envGroupIds` set the build-time environment and are only valid for `git` sources; the request fails if any are provided with `image`. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
create_build_source_request = RenderAPI::CreateBuildSourceRequest.new({owner_id: 'owner_id_example', name: 'name_example'}) # CreateBuildSourceRequest | 

begin
  # Create a build source
  result = api_instance.create_build_source(create_build_source_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->create_build_source: #{e}"
end
```

#### Using the create_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListBuildSources200ResponseInnerBuildSource>, Integer, Hash)> create_build_source_with_http_info(create_build_source_request)

```ruby
begin
  # Create a build source
  data, status_code, headers = api_instance.create_build_source_with_http_info(create_build_source_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListBuildSources200ResponseInnerBuildSource>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->create_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_build_source_request** | [**CreateBuildSourceRequest**](CreateBuildSourceRequest.md) |  |  |

### Return type

[**ListBuildSources200ResponseInnerBuildSource**](ListBuildSources200ResponseInnerBuildSource.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_build_source

> delete_build_source(build_source_id)

Delete a build source

Delete the build source with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 

begin
  # Delete a build source
  api_instance.delete_build_source(build_source_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->delete_build_source: #{e}"
end
```

#### Using the delete_build_source_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_build_source_with_http_info(build_source_id)

```ruby
begin
  # Delete a build source
  data, status_code, headers = api_instance.delete_build_source_with_http_info(build_source_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->delete_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_build_source_env_var

> delete_build_source_env_var(build_source_id, env_var_key)

Delete environment variable

Delete a particular environment variable from a particular build source.  This only applies to environment variables set directly on the build source, not to environment variables in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_var_key = 'env_var_key_example' # String | The name of the environment variable

begin
  # Delete environment variable
  api_instance.delete_build_source_env_var(build_source_id, env_var_key)
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->delete_build_source_env_var: #{e}"
end
```

#### Using the delete_build_source_env_var_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_build_source_env_var_with_http_info(build_source_id, env_var_key)

```ruby
begin
  # Delete environment variable
  data, status_code, headers = api_instance.delete_build_source_env_var_with_http_info(build_source_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->delete_build_source_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_var_key** | **String** | The name of the environment variable |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_build_source_secret_file

> delete_build_source_secret_file(build_source_id, env_var_key)

Delete secret file

Delete a particular secret file from a particular build source.  This only applies to secret files set directly on the build source, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_var_key = 'env_var_key_example' # String | The file name of the secret file

begin
  # Delete secret file
  api_instance.delete_build_source_secret_file(build_source_id, env_var_key)
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->delete_build_source_secret_file: #{e}"
end
```

#### Using the delete_build_source_secret_file_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_build_source_secret_file_with_http_info(build_source_id, env_var_key)

```ruby
begin
  # Delete secret file
  data, status_code, headers = api_instance.delete_build_source_secret_file_with_http_info(build_source_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->delete_build_source_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_var_key** | **String** | The file name of the secret file |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_build_source

> <ListBuildSources200ResponseInnerBuildSource> get_build_source(build_source_id)

Retrieve a build source

Retrieve a shared build source by ID 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 

begin
  # Retrieve a build source
  result = api_instance.get_build_source(build_source_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->get_build_source: #{e}"
end
```

#### Using the get_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListBuildSources200ResponseInnerBuildSource>, Integer, Hash)> get_build_source_with_http_info(build_source_id)

```ruby
begin
  # Retrieve a build source
  data, status_code, headers = api_instance.get_build_source_with_http_info(build_source_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListBuildSources200ResponseInnerBuildSource>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->get_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |

### Return type

[**ListBuildSources200ResponseInnerBuildSource**](ListBuildSources200ResponseInnerBuildSource.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_env_vars_for_build_source

> <Array<EnvVarWithCursor>> get_env_vars_for_build_source(build_source_id, opts)

List environment variables

List all environment variables for the build source with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List environment variables
  result = api_instance.get_env_vars_for_build_source(build_source_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->get_env_vars_for_build_source: #{e}"
end
```

#### Using the get_env_vars_for_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<EnvVarWithCursor>>, Integer, Hash)> get_env_vars_for_build_source_with_http_info(build_source_id, opts)

```ruby
begin
  # List environment variables
  data, status_code, headers = api_instance.get_env_vars_for_build_source_with_http_info(build_source_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<EnvVarWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->get_env_vars_for_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;EnvVarWithCursor&gt;**](EnvVarWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## link_env_group_to_build_source

> <EnvGroup> link_env_group_to_build_source(build_source_id, env_group_id)

Link environment group

Link a particular environment group to a particular build source.  The build source will have access to the environment variables and secret files in the group at build time. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group

begin
  # Link environment group
  result = api_instance.link_env_group_to_build_source(build_source_id, env_group_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->link_env_group_to_build_source: #{e}"
end
```

#### Using the link_env_group_to_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvGroup>, Integer, Hash)> link_env_group_to_build_source_with_http_info(build_source_id, env_group_id)

```ruby
begin
  # Link environment group
  data, status_code, headers = api_instance.link_env_group_to_build_source_with_http_info(build_source_id, env_group_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvGroup>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->link_env_group_to_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |

### Return type

[**EnvGroup**](EnvGroup.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## link_services_to_build_source

> <LinkServicesToBuildSource200Response> link_services_to_build_source(build_source_id, link_services_to_build_source_request)

Link services

Link services to a build source. Each service links on its own: a service that fails to link doesn't stop the others, and its entry in `services` says why. Nothing links when the build source would pass 150 linked services, or when `deploy` is invalid.  By default, each newly linked service with autodeploy enabled deploys. Use `deploy.serviceScope` to deploy none of them (`none`), or to choose which of them deploy (`custom`), regardless of their autodeploy setting. With `custom`, `deploy.serviceIds` must also be in `serviceIds`.  The services that deploy share one build. If the build source has an up-to-date build, they deploy it instead of starting a new one. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
link_services_to_build_source_request = RenderAPI::LinkServicesToBuildSourceRequest.new({service_ids: ['service_ids_example']}) # LinkServicesToBuildSourceRequest | 

begin
  # Link services
  result = api_instance.link_services_to_build_source(build_source_id, link_services_to_build_source_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->link_services_to_build_source: #{e}"
end
```

#### Using the link_services_to_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<LinkServicesToBuildSource200Response>, Integer, Hash)> link_services_to_build_source_with_http_info(build_source_id, link_services_to_build_source_request)

```ruby
begin
  # Link services
  data, status_code, headers = api_instance.link_services_to_build_source_with_http_info(build_source_id, link_services_to_build_source_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <LinkServicesToBuildSource200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->link_services_to_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **link_services_to_build_source_request** | [**LinkServicesToBuildSourceRequest**](LinkServicesToBuildSourceRequest.md) |  |  |

### Return type

[**LinkServicesToBuildSource200Response**](LinkServicesToBuildSource200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## list_build_sources

> <Array<ListBuildSources200ResponseInner>> list_build_sources(opts)

List build sources

List build sources matching the provided filters. If `ownerId` is omitted, returns build sources across every workspace you can view. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
opts = {
  name: ['inner_example'], # Array<String> | Filter by name
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  project_id: 'project_id_example', # String | 
  include_previews: true, # Boolean | Include previews in the response
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for resources created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp)
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List build sources
  result = api_instance.list_build_sources(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->list_build_sources: #{e}"
end
```

#### Using the list_build_sources_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListBuildSources200ResponseInner>>, Integer, Hash)> list_build_sources_with_http_info(opts)

```ruby
begin
  # List build sources
  data, status_code, headers = api_instance.list_build_sources_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListBuildSources200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->list_build_sources_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **project_id** | **String** |  | [optional] |
| **include_previews** | **Boolean** | Include previews in the response | [optional][default to true] |
| **created_before** | **Time** | Filter for resources created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for resources created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;ListBuildSources200ResponseInner&gt;**](ListBuildSources200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_builds_in_build_source

> <Array<ListBuildsInBuildSource200ResponseInner>> list_builds_in_build_source(build_source_id, opts)

List builds in a build source

List builds in a build source, newest first. Pass the last item's `cursor` as the `cursor` parameter to fetch the next page. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List builds in a build source
  result = api_instance.list_builds_in_build_source(build_source_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->list_builds_in_build_source: #{e}"
end
```

#### Using the list_builds_in_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListBuildsInBuildSource200ResponseInner>>, Integer, Hash)> list_builds_in_build_source_with_http_info(build_source_id, opts)

```ruby
begin
  # List builds in a build source
  data, status_code, headers = api_instance.list_builds_in_build_source_with_http_info(build_source_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListBuildsInBuildSource200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->list_builds_in_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;ListBuildsInBuildSource200ResponseInner&gt;**](ListBuildsInBuildSource200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_secret_files_for_build_source

> <Array<SecretFileWithCursor>> list_secret_files_for_build_source(build_source_id, opts)

List secret files

List all secret files for the build source with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List secret files
  result = api_instance.list_secret_files_for_build_source(build_source_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->list_secret_files_for_build_source: #{e}"
end
```

#### Using the list_secret_files_for_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SecretFileWithCursor>>, Integer, Hash)> list_secret_files_for_build_source_with_http_info(build_source_id, opts)

```ruby
begin
  # List secret files
  data, status_code, headers = api_instance.list_secret_files_for_build_source_with_http_info(build_source_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SecretFileWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->list_secret_files_for_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;SecretFileWithCursor&gt;**](SecretFileWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_build_source_build

> <ListBuildsInBuildSource200ResponseInnerBuild> retrieve_build_source_build(build_source_id, build_id)

Retrieve a build

Retrieve a build of a build source, including its status. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
build_id = 'build_id_example' # String | 

begin
  # Retrieve a build
  result = api_instance.retrieve_build_source_build(build_source_id, build_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->retrieve_build_source_build: #{e}"
end
```

#### Using the retrieve_build_source_build_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListBuildsInBuildSource200ResponseInnerBuild>, Integer, Hash)> retrieve_build_source_build_with_http_info(build_source_id, build_id)

```ruby
begin
  # Retrieve a build
  data, status_code, headers = api_instance.retrieve_build_source_build_with_http_info(build_source_id, build_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListBuildsInBuildSource200ResponseInnerBuild>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->retrieve_build_source_build_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **build_id** | **String** |  |  |

### Return type

[**ListBuildsInBuildSource200ResponseInnerBuild**](ListBuildsInBuildSource200ResponseInnerBuild.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_build_source_env_var

> <EnvVar> retrieve_build_source_env_var(build_source_id, env_var_key)

Retrieve environment variable

Retrieve a particular environment variable for a particular build source.  This only applies to environment variables set directly on the build source, not to environment variables in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_var_key = 'env_var_key_example' # String | The name of the environment variable

begin
  # Retrieve environment variable
  result = api_instance.retrieve_build_source_env_var(build_source_id, env_var_key)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->retrieve_build_source_env_var: #{e}"
end
```

#### Using the retrieve_build_source_env_var_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvVar>, Integer, Hash)> retrieve_build_source_env_var_with_http_info(build_source_id, env_var_key)

```ruby
begin
  # Retrieve environment variable
  data, status_code, headers = api_instance.retrieve_build_source_env_var_with_http_info(build_source_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvVar>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->retrieve_build_source_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_var_key** | **String** | The name of the environment variable |  |

### Return type

[**EnvVar**](EnvVar.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_build_source_secret_file

> <SecretFile> retrieve_build_source_secret_file(build_source_id, env_var_key)

Retrieve secret file

Retrieve a particular secret file for a particular build source.  This only applies to secret files set directly on the build source, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_var_key = 'env_var_key_example' # String | The file name of the secret file

begin
  # Retrieve secret file
  result = api_instance.retrieve_build_source_secret_file(build_source_id, env_var_key)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->retrieve_build_source_secret_file: #{e}"
end
```

#### Using the retrieve_build_source_secret_file_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SecretFile>, Integer, Hash)> retrieve_build_source_secret_file_with_http_info(build_source_id, env_var_key)

```ruby
begin
  # Retrieve secret file
  data, status_code, headers = api_instance.retrieve_build_source_secret_file_with_http_info(build_source_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SecretFile>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->retrieve_build_source_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_var_key** | **String** | The file name of the secret file |  |

### Return type

[**SecretFile**](SecretFile.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## trigger_build_source_build

> <TriggerBuildSourceBuild201Response> trigger_build_source_build(build_source_id, opts)

Trigger a build

Start a new build of the build source, even if an up-to-date build already exists. Builds at the current HEAD of the build source's branch unless `commitId` is specified.  By default, all services linked to the build source with autodeploy enabled will be deployed. Use `deploy.serviceScope` to override this and choose specific linked services.  Updating a build source or its build-time environment (env vars, secret files, env groups) with the REST API does not build it. Call this endpoint after those changes to build them.  Only `git` build sources can be built. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
opts = {
  trigger_build_source_build_request: RenderAPI::TriggerBuildSourceBuildRequest.new # TriggerBuildSourceBuildRequest | 
}

begin
  # Trigger a build
  result = api_instance.trigger_build_source_build(build_source_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->trigger_build_source_build: #{e}"
end
```

#### Using the trigger_build_source_build_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TriggerBuildSourceBuild201Response>, Integer, Hash)> trigger_build_source_build_with_http_info(build_source_id, opts)

```ruby
begin
  # Trigger a build
  data, status_code, headers = api_instance.trigger_build_source_build_with_http_info(build_source_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TriggerBuildSourceBuild201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->trigger_build_source_build_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **trigger_build_source_build_request** | [**TriggerBuildSourceBuildRequest**](TriggerBuildSourceBuildRequest.md) |  | [optional] |

### Return type

[**TriggerBuildSourceBuild201Response**](TriggerBuildSourceBuild201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## unlink_env_group_from_build_source

> unlink_env_group_from_build_source(build_source_id, env_group_id)

Unlink environment group

Unlink a particular environment group from a particular build source.  The build source will lose access to the environment variables and secret files in the group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_group_id = 'env_group_id_example' # String | Filter for resources that belong to an environment group

begin
  # Unlink environment group
  api_instance.unlink_env_group_from_build_source(build_source_id, env_group_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->unlink_env_group_from_build_source: #{e}"
end
```

#### Using the unlink_env_group_from_build_source_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> unlink_env_group_from_build_source_with_http_info(build_source_id, env_group_id)

```ruby
begin
  # Unlink environment group
  data, status_code, headers = api_instance.unlink_env_group_from_build_source_with_http_info(build_source_id, env_group_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->unlink_env_group_from_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_group_id** | **String** | Filter for resources that belong to an environment group |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_build_source

> <ListBuildSources200ResponseInnerBuildSource> update_build_source(build_source_id, update_build_source_request)

Update a build source

Update a shared build source. Each top-level field is a true patch, unset fields are left unchanged.  Supplying `git` or `image` can change the build source's underlying identity: - `image` on a git-backed build source switches it to image-backed - `git` on an image-backed build source switches it to git-backed - `git` on a build source that's already git-backed is a pure   patch onto the existing config 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
update_build_source_request = RenderAPI::UpdateBuildSourceRequest.new # UpdateBuildSourceRequest | 

begin
  # Update a build source
  result = api_instance.update_build_source(build_source_id, update_build_source_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_build_source: #{e}"
end
```

#### Using the update_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListBuildSources200ResponseInnerBuildSource>, Integer, Hash)> update_build_source_with_http_info(build_source_id, update_build_source_request)

```ruby
begin
  # Update a build source
  data, status_code, headers = api_instance.update_build_source_with_http_info(build_source_id, update_build_source_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListBuildSources200ResponseInnerBuildSource>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **update_build_source_request** | [**UpdateBuildSourceRequest**](UpdateBuildSourceRequest.md) |  |  |

### Return type

[**ListBuildSources200ResponseInnerBuildSource**](ListBuildSources200ResponseInnerBuildSource.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_build_source_env_var

> <EnvVar> update_build_source_env_var(build_source_id, env_var_key, add_update_env_var_input)

Add or update environment variable

Add or update a particular environment variable for a particular build source.  This only applies to environment variables set directly on the build source, not to environment variables in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
env_var_key = 'env_var_key_example' # String | The name of the environment variable
add_update_env_var_input = RenderAPI::EnvVarGenerateValue.new({generate_value: false}) # AddUpdateEnvVarInput | 

begin
  # Add or update environment variable
  result = api_instance.update_build_source_env_var(build_source_id, env_var_key, add_update_env_var_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_build_source_env_var: #{e}"
end
```

#### Using the update_build_source_env_var_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvVar>, Integer, Hash)> update_build_source_env_var_with_http_info(build_source_id, env_var_key, add_update_env_var_input)

```ruby
begin
  # Add or update environment variable
  data, status_code, headers = api_instance.update_build_source_env_var_with_http_info(build_source_id, env_var_key, add_update_env_var_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvVar>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_build_source_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **env_var_key** | **String** | The name of the environment variable |  |
| **add_update_env_var_input** | [**AddUpdateEnvVarInput**](AddUpdateEnvVarInput.md) |  |  |

### Return type

[**EnvVar**](EnvVar.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_env_vars_for_build_source

> <Array<EnvVarWithCursor>> update_env_vars_for_build_source(build_source_id, update_env_vars_for_service_request_inner)

Update environment variables

Replace all environment variables for a build source with the provided list of environment variables.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
update_env_vars_for_service_request_inner = [RenderAPI::UpdateEnvVarsForServiceRequestInnerOneOf.new({key: 'key_example', value: 'value_example'})] # Array<UpdateEnvVarsForServiceRequestInner> | 

begin
  # Update environment variables
  result = api_instance.update_env_vars_for_build_source(build_source_id, update_env_vars_for_service_request_inner)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_env_vars_for_build_source: #{e}"
end
```

#### Using the update_env_vars_for_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<EnvVarWithCursor>>, Integer, Hash)> update_env_vars_for_build_source_with_http_info(build_source_id, update_env_vars_for_service_request_inner)

```ruby
begin
  # Update environment variables
  data, status_code, headers = api_instance.update_env_vars_for_build_source_with_http_info(build_source_id, update_env_vars_for_service_request_inner)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<EnvVarWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_env_vars_for_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **update_env_vars_for_service_request_inner** | [**Array&lt;UpdateEnvVarsForServiceRequestInner&gt;**](UpdateEnvVarsForServiceRequestInner.md) |  |  |

### Return type

[**Array&lt;EnvVarWithCursor&gt;**](EnvVarWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_secret_files_for_build_source

> <Array<SecretFileWithCursor>> update_secret_files_for_build_source(build_source_id, update_secret_files_for_service_request_inner)

Update secret files

Replace all secret files for a build source with the provided list of secret files.  **Any of the build source's existing secret files not included in this request will be deleted.**  This only applies to secret files set directly on the build source, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BuildSourcesApi.new
build_source_id = 'build_source_id_example' # String | 
update_secret_files_for_service_request_inner = [RenderAPI::UpdateSecretFilesForServiceRequestInner.new({name: 'name_example', content: 'content_example'})] # Array<UpdateSecretFilesForServiceRequestInner> | 

begin
  # Update secret files
  result = api_instance.update_secret_files_for_build_source(build_source_id, update_secret_files_for_service_request_inner)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_secret_files_for_build_source: #{e}"
end
```

#### Using the update_secret_files_for_build_source_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SecretFileWithCursor>>, Integer, Hash)> update_secret_files_for_build_source_with_http_info(build_source_id, update_secret_files_for_service_request_inner)

```ruby
begin
  # Update secret files
  data, status_code, headers = api_instance.update_secret_files_for_build_source_with_http_info(build_source_id, update_secret_files_for_service_request_inner)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SecretFileWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BuildSourcesApi->update_secret_files_for_build_source_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_source_id** | **String** |  |  |
| **update_secret_files_for_service_request_inner** | [**Array&lt;UpdateSecretFilesForServiceRequestInner&gt;**](UpdateSecretFilesForServiceRequestInner.md) |  |  |

### Return type

[**Array&lt;SecretFileWithCursor&gt;**](SecretFileWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

