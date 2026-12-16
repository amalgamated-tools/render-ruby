# RenderAPI::ServicesApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_or_update_secret_file**](ServicesApi.md#add_or_update_secret_file) | **PUT** /services/{serviceId}/secret-files/{envVarKey} | Add or update secret file |
| [**autoscale_service**](ServicesApi.md#autoscale_service) | **PUT** /services/{serviceId}/autoscaling | Update autoscaling config |
| [**create_service**](ServicesApi.md#create_service) | **POST** /services | Create service |
| [**delete_autoscaling_config**](ServicesApi.md#delete_autoscaling_config) | **DELETE** /services/{serviceId}/autoscaling | Delete autoscaling config |
| [**delete_env_var**](ServicesApi.md#delete_env_var) | **DELETE** /services/{serviceId}/env-vars/{envVarKey} | Delete environment variable |
| [**delete_secret_file**](ServicesApi.md#delete_secret_file) | **DELETE** /services/{serviceId}/secret-files/{envVarKey} | Delete secret file |
| [**delete_service**](ServicesApi.md#delete_service) | **DELETE** /services/{serviceId} | Delete service |
| [**get_env_vars_for_service**](ServicesApi.md#get_env_vars_for_service) | **GET** /services/{serviceId}/env-vars | List environment variables |
| [**list_events**](ServicesApi.md#list_events) | **GET** /services/{serviceId}/events | List events |
| [**list_instances**](ServicesApi.md#list_instances) | **GET** /services/{serviceId}/instances | List instances |
| [**list_secret_files_for_service**](ServicesApi.md#list_secret_files_for_service) | **GET** /services/{serviceId}/secret-files | List secret files |
| [**list_services**](ServicesApi.md#list_services) | **GET** /services | List services |
| [**preview_service**](ServicesApi.md#preview_service) | **POST** /services/{serviceId}/preview | Create service preview (image-backed) |
| [**purge_cache**](ServicesApi.md#purge_cache) | **POST** /services/{serviceId}/cache/purge | Purge Web Service Cache |
| [**restart_service**](ServicesApi.md#restart_service) | **POST** /services/{serviceId}/restart | Restart service |
| [**resume_service**](ServicesApi.md#resume_service) | **POST** /services/{serviceId}/resume | Resume service |
| [**retrieve_env_var**](ServicesApi.md#retrieve_env_var) | **GET** /services/{serviceId}/env-vars/{envVarKey} | Retrieve environment variable |
| [**retrieve_secret_file**](ServicesApi.md#retrieve_secret_file) | **GET** /services/{serviceId}/secret-files/{envVarKey} | Retrieve secret file |
| [**retrieve_service**](ServicesApi.md#retrieve_service) | **GET** /services/{serviceId} | Retrieve service |
| [**retrieve_service_outbound_ips**](ServicesApi.md#retrieve_service_outbound_ips) | **GET** /services/{serviceId}/outbound-ips | Retrieve service outbound IPs |
| [**scale_service**](ServicesApi.md#scale_service) | **POST** /services/{serviceId}/scale | Scale instance count |
| [**suspend_service**](ServicesApi.md#suspend_service) | **POST** /services/{serviceId}/suspend | Suspend service |
| [**update_env_var**](ServicesApi.md#update_env_var) | **PUT** /services/{serviceId}/env-vars/{envVarKey} | Add or update environment variable |
| [**update_env_vars_for_service**](ServicesApi.md#update_env_vars_for_service) | **PUT** /services/{serviceId}/env-vars | Update environment variables |
| [**update_secret_files_for_service**](ServicesApi.md#update_secret_files_for_service) | **PUT** /services/{serviceId}/secret-files | Update secret files |
| [**update_service**](ServicesApi.md#update_service) | **PATCH** /services/{serviceId} | Update service |


## add_or_update_secret_file

> <SecretFile> add_or_update_secret_file(service_id, env_var_key, add_or_update_secret_file_request)

Add or update secret file

Add or update a particular secret file for a particular service.  This only applies to secret files set directly on the service, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
env_var_key = 'env_var_key_example' # String | The file name of the secret file
add_or_update_secret_file_request = RenderAPI::AddOrUpdateSecretFileRequest.new # AddOrUpdateSecretFileRequest | 

begin
  # Add or update secret file
  result = api_instance.add_or_update_secret_file(service_id, env_var_key, add_or_update_secret_file_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->add_or_update_secret_file: #{e}"
end
```

#### Using the add_or_update_secret_file_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SecretFile>, Integer, Hash)> add_or_update_secret_file_with_http_info(service_id, env_var_key, add_or_update_secret_file_request)

```ruby
begin
  # Add or update secret file
  data, status_code, headers = api_instance.add_or_update_secret_file_with_http_info(service_id, env_var_key, add_or_update_secret_file_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SecretFile>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->add_or_update_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **env_var_key** | **String** | The file name of the secret file |  |
| **add_or_update_secret_file_request** | [**AddOrUpdateSecretFileRequest**](AddOrUpdateSecretFileRequest.md) |  |  |

### Return type

[**SecretFile**](SecretFile.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## autoscale_service

> <AutoscaleServiceRequest> autoscale_service(service_id, autoscale_service_request)

Update autoscaling config

Update the [autoscaling](https://render.com/docs/scaling#autoscaling) config for the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
autoscale_service_request = RenderAPI::AutoscaleServiceRequest.new({enabled: false, min: 37, max: 37, criteria: RenderAPI::AutoscaleServiceRequestCriteria.new({cpu: RenderAPI::AutoscaleServiceRequestCriteriaCpu.new({enabled: false, percentage: 37}), memory: RenderAPI::AutoscaleServiceRequestCriteriaCpu.new({enabled: false, percentage: 37})})}) # AutoscaleServiceRequest | 

begin
  # Update autoscaling config
  result = api_instance.autoscale_service(service_id, autoscale_service_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->autoscale_service: #{e}"
end
```

#### Using the autoscale_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AutoscaleServiceRequest>, Integer, Hash)> autoscale_service_with_http_info(service_id, autoscale_service_request)

```ruby
begin
  # Update autoscaling config
  data, status_code, headers = api_instance.autoscale_service_with_http_info(service_id, autoscale_service_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AutoscaleServiceRequest>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->autoscale_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **autoscale_service_request** | [**AutoscaleServiceRequest**](AutoscaleServiceRequest.md) |  |  |

### Return type

[**AutoscaleServiceRequest**](AutoscaleServiceRequest.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_service

> <ServiceAndDeploy> create_service(service_post)

Create service

Creates a new Render service in the specified workspace with the specified configuration.  400 with `code: build_source_region_mismatch` if `buildSourceId` names a git-backed Build Source in a different region than the service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_post = RenderAPI::ServicePOST.new({type: RenderAPI::ServiceType::STATIC_SITE, name: 'name_example', owner_id: 'owner_id_example'}) # ServicePOST | 

begin
  # Create service
  result = api_instance.create_service(service_post)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->create_service: #{e}"
end
```

#### Using the create_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ServiceAndDeploy>, Integer, Hash)> create_service_with_http_info(service_post)

```ruby
begin
  # Create service
  data, status_code, headers = api_instance.create_service_with_http_info(service_post)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ServiceAndDeploy>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->create_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_post** | [**ServicePOST**](ServicePOST.md) |  |  |

### Return type

[**ServiceAndDeploy**](ServiceAndDeploy.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_autoscaling_config

> delete_autoscaling_config(service_id)

Delete autoscaling config

Delete the autoscaling config for a service given the service id. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Delete autoscaling config
  api_instance.delete_autoscaling_config(service_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_autoscaling_config: #{e}"
end
```

#### Using the delete_autoscaling_config_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_autoscaling_config_with_http_info(service_id)

```ruby
begin
  # Delete autoscaling config
  data, status_code, headers = api_instance.delete_autoscaling_config_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_autoscaling_config_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_env_var

> delete_env_var(service_id, env_var_key)

Delete environment variable

Delete a particular environment variable from a particular service.  This only applies to environment variables set directly on the service, not to environment variables in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
env_var_key = 'env_var_key_example' # String | The name of the environment variable

begin
  # Delete environment variable
  api_instance.delete_env_var(service_id, env_var_key)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_env_var: #{e}"
end
```

#### Using the delete_env_var_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_env_var_with_http_info(service_id, env_var_key)

```ruby
begin
  # Delete environment variable
  data, status_code, headers = api_instance.delete_env_var_with_http_info(service_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **env_var_key** | **String** | The name of the environment variable |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_secret_file

> delete_secret_file(service_id, env_var_key)

Delete secret file

Delete a particular secret file from a particular service.  This only applies to secret files set directly on the service, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
env_var_key = 'env_var_key_example' # String | The file name of the secret file

begin
  # Delete secret file
  api_instance.delete_secret_file(service_id, env_var_key)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_secret_file: #{e}"
end
```

#### Using the delete_secret_file_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_secret_file_with_http_info(service_id, env_var_key)

```ruby
begin
  # Delete secret file
  data, status_code, headers = api_instance.delete_secret_file_with_http_info(service_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **env_var_key** | **String** | The file name of the secret file |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_service

> delete_service(service_id)

Delete service

Delete the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Delete service
  api_instance.delete_service(service_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_service: #{e}"
end
```

#### Using the delete_service_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_service_with_http_info(service_id)

```ruby
begin
  # Delete service
  data, status_code, headers = api_instance.delete_service_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->delete_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_env_vars_for_service

> <Array<EnvVarWithCursor>> get_env_vars_for_service(service_id, opts)

List environment variables

List all environment variables for the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List environment variables
  result = api_instance.get_env_vars_for_service(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->get_env_vars_for_service: #{e}"
end
```

#### Using the get_env_vars_for_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<EnvVarWithCursor>>, Integer, Hash)> get_env_vars_for_service_with_http_info(service_id, opts)

```ruby
begin
  # List environment variables
  data, status_code, headers = api_instance.get_env_vars_for_service_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<EnvVarWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->get_env_vars_for_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;EnvVarWithCursor&gt;**](EnvVarWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_events

> <Array<ServiceEventWithCursor>> list_events(service_id, opts)

List events

List recent events that occurred for the service with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  type: 'artifact_fetch_failed', # String | The type of event to filter to
  start_time: Time.parse('2021-06-17T08:15:30Z'), # Time | Epoch/Unix timestamp of start of time range to return. Defaults to `now() - 1 hour`.
  end_time: Time.parse('2021-06-17T08:30:30Z'), # Time | Epoch/Unix timestamp of end of time range to return. Defaults to `now()`.
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List events
  result = api_instance.list_events(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_events: #{e}"
end
```

#### Using the list_events_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ServiceEventWithCursor>>, Integer, Hash)> list_events_with_http_info(service_id, opts)

```ruby
begin
  # List events
  data, status_code, headers = api_instance.list_events_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ServiceEventWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_events_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **type** | **String** | The type of event to filter to | [optional] |
| **start_time** | **Time** | Epoch/Unix timestamp of start of time range to return. Defaults to &#x60;now() - 1 hour&#x60;. | [optional] |
| **end_time** | **Time** | Epoch/Unix timestamp of end of time range to return. Defaults to &#x60;now()&#x60;. | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;ServiceEventWithCursor&gt;**](ServiceEventWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_instances

> <Array<ServiceInstance>> list_instances(service_id)

List instances

List instances for the provided service.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # List instances
  result = api_instance.list_instances(service_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_instances: #{e}"
end
```

#### Using the list_instances_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ServiceInstance>>, Integer, Hash)> list_instances_with_http_info(service_id)

```ruby
begin
  # List instances
  data, status_code, headers = api_instance.list_instances_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ServiceInstance>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_instances_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

[**Array&lt;ServiceInstance&gt;**](ServiceInstance.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_secret_files_for_service

> <Array<SecretFileWithCursor>> list_secret_files_for_service(service_id, opts)

List secret files

List all secret files for the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List secret files
  result = api_instance.list_secret_files_for_service(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_secret_files_for_service: #{e}"
end
```

#### Using the list_secret_files_for_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SecretFileWithCursor>>, Integer, Hash)> list_secret_files_for_service_with_http_info(service_id, opts)

```ruby
begin
  # List secret files
  data, status_code, headers = api_instance.list_secret_files_for_service_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SecretFileWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_secret_files_for_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;SecretFileWithCursor&gt;**](SecretFileWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_services

> <Array<ServiceWithCursor>> list_services(opts)

List services

List services matching the provided filters. If no filters are provided, returns all services you have permissions to view. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
opts = {
  name: ['inner_example'], # Array<String> | Filter by name
  type: [RenderAPI::ServiceType::STATIC_SITE], # Array<ServiceType> | Filter for types of services
  environment_id: ['inner_example'], # Array<String> | Filter for resources that belong to an environment
  env: [RenderAPI::ServiceRuntime::DOCKER], # Array<ServiceRuntime> | Filter for environments (runtimes) of services (deprecated; use `runtime` instead)
  region: [RenderAPI::Region::FRANKFURT], # Array<Region> | Filter by resource region
  suspended: ['suspended'], # Array<String> | Filter resources based on whether they're suspended or not suspended
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for resources created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp)
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  include_previews: true, # Boolean | Include previews in the response
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List services
  result = api_instance.list_services(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_services: #{e}"
end
```

#### Using the list_services_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ServiceWithCursor>>, Integer, Hash)> list_services_with_http_info(opts)

```ruby
begin
  # List services
  data, status_code, headers = api_instance.list_services_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ServiceWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->list_services_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **type** | [**Array&lt;ServiceType&gt;**](ServiceType.md) | Filter for types of services | [optional] |
| **environment_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources that belong to an environment | [optional] |
| **env** | [**Array&lt;ServiceRuntime&gt;**](ServiceRuntime.md) | Filter for environments (runtimes) of services (deprecated; use &#x60;runtime&#x60; instead) | [optional] |
| **region** | [**Array&lt;Region&gt;**](Region.md) | Filter by resource region | [optional] |
| **suspended** | [**Array&lt;String&gt;**](String.md) | Filter resources based on whether they&#39;re suspended or not suspended | [optional] |
| **created_before** | **Time** | Filter for resources created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for resources created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **include_previews** | **Boolean** | Include previews in the response | [optional][default to true] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;ServiceWithCursor&gt;**](ServiceWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## preview_service

> <ServiceAndDeploy> preview_service(service_id, preview_input)

Create service preview (image-backed)

Create a preview instance for an image-backed service. The preview uses the settings of the base service (referenced by `serviceId`), except settings overridden via provided parameters.  View all active previews from your service's Previews tab in the Render Dashboard.  Note that you can't create previews for Git-backed services using the Render API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
preview_input = RenderAPI::PreviewInput.new({image_path: 'docker.io/library/nginx:latest'}) # PreviewInput | 

begin
  # Create service preview (image-backed)
  result = api_instance.preview_service(service_id, preview_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->preview_service: #{e}"
end
```

#### Using the preview_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ServiceAndDeploy>, Integer, Hash)> preview_service_with_http_info(service_id, preview_input)

```ruby
begin
  # Create service preview (image-backed)
  data, status_code, headers = api_instance.preview_service_with_http_info(service_id, preview_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ServiceAndDeploy>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->preview_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **preview_input** | [**PreviewInput**](PreviewInput.md) |  |  |

### Return type

[**ServiceAndDeploy**](ServiceAndDeploy.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## purge_cache

> purge_cache(service_id)

Purge Web Service Cache

Trigger cache purge for the web service if caching is enabled. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Purge Web Service Cache
  api_instance.purge_cache(service_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->purge_cache: #{e}"
end
```

#### Using the purge_cache_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> purge_cache_with_http_info(service_id)

```ruby
begin
  # Purge Web Service Cache
  data, status_code, headers = api_instance.purge_cache_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->purge_cache_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## restart_service

> restart_service(service_id)

Restart service

Restart the service with the provided ID.  Not supported for cron jobs. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Restart service
  api_instance.restart_service(service_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->restart_service: #{e}"
end
```

#### Using the restart_service_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> restart_service_with_http_info(service_id)

```ruby
begin
  # Restart service
  data, status_code, headers = api_instance.restart_service_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->restart_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## resume_service

> resume_service(service_id)

Resume service

Resume the service with the provided ID (if it's currently suspended). 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Resume service
  api_instance.resume_service(service_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->resume_service: #{e}"
end
```

#### Using the resume_service_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> resume_service_with_http_info(service_id)

```ruby
begin
  # Resume service
  data, status_code, headers = api_instance.resume_service_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->resume_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_env_var

> <EnvVar> retrieve_env_var(service_id, env_var_key)

Retrieve environment variable

Retrieve a particular environment variable for a particular service.  This only applies to environment variables set directly on the service, not to environment variables in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
env_var_key = 'env_var_key_example' # String | The name of the environment variable

begin
  # Retrieve environment variable
  result = api_instance.retrieve_env_var(service_id, env_var_key)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_env_var: #{e}"
end
```

#### Using the retrieve_env_var_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvVar>, Integer, Hash)> retrieve_env_var_with_http_info(service_id, env_var_key)

```ruby
begin
  # Retrieve environment variable
  data, status_code, headers = api_instance.retrieve_env_var_with_http_info(service_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvVar>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **env_var_key** | **String** | The name of the environment variable |  |

### Return type

[**EnvVar**](EnvVar.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_secret_file

> <SecretFile> retrieve_secret_file(service_id, env_var_key)

Retrieve secret file

Retrieve a particular secret file for a particular service.  This only applies to secret files set directly on the service, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
env_var_key = 'env_var_key_example' # String | The file name of the secret file

begin
  # Retrieve secret file
  result = api_instance.retrieve_secret_file(service_id, env_var_key)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_secret_file: #{e}"
end
```

#### Using the retrieve_secret_file_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SecretFile>, Integer, Hash)> retrieve_secret_file_with_http_info(service_id, env_var_key)

```ruby
begin
  # Retrieve secret file
  data, status_code, headers = api_instance.retrieve_secret_file_with_http_info(service_id, env_var_key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SecretFile>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_secret_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **env_var_key** | **String** | The file name of the secret file |  |

### Return type

[**SecretFile**](SecretFile.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_service

> <Service> retrieve_service(service_id)

Retrieve service

Retrieve the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Retrieve service
  result = api_instance.retrieve_service(service_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_service: #{e}"
end
```

#### Using the retrieve_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Service>, Integer, Hash)> retrieve_service_with_http_info(service_id)

```ruby
begin
  # Retrieve service
  data, status_code, headers = api_instance.retrieve_service_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Service>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

[**Service**](Service.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_service_outbound_ips

> <OutboundIps> retrieve_service_outbound_ips(service_id)

Retrieve service outbound IPs

Retrieve the IP addresses the service's outbound traffic originates from.  A service uses either a dedicated IP set that applies to it, or the shared Render IPs for its region. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Retrieve service outbound IPs
  result = api_instance.retrieve_service_outbound_ips(service_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_service_outbound_ips: #{e}"
end
```

#### Using the retrieve_service_outbound_ips_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OutboundIps>, Integer, Hash)> retrieve_service_outbound_ips_with_http_info(service_id)

```ruby
begin
  # Retrieve service outbound IPs
  data, status_code, headers = api_instance.retrieve_service_outbound_ips_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OutboundIps>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->retrieve_service_outbound_ips_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

[**OutboundIps**](OutboundIps.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## scale_service

> scale_service(service_id, scale_service_request)

Scale instance count

[Scale](https://render.com/docs/scaling#manual-scaling) the service with the provided ID to a fixed number of instances.  Render ignores this value as long as autoscaling is enabled for the service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
scale_service_request = RenderAPI::ScaleServiceRequest.new({num_instances: 3}) # ScaleServiceRequest | 

begin
  # Scale instance count
  api_instance.scale_service(service_id, scale_service_request)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->scale_service: #{e}"
end
```

#### Using the scale_service_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> scale_service_with_http_info(service_id, scale_service_request)

```ruby
begin
  # Scale instance count
  data, status_code, headers = api_instance.scale_service_with_http_info(service_id, scale_service_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->scale_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **scale_service_request** | [**ScaleServiceRequest**](ScaleServiceRequest.md) |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## suspend_service

> suspend_service(service_id)

Suspend service

Suspend the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Suspend service
  api_instance.suspend_service(service_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->suspend_service: #{e}"
end
```

#### Using the suspend_service_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> suspend_service_with_http_info(service_id)

```ruby
begin
  # Suspend service
  data, status_code, headers = api_instance.suspend_service_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->suspend_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_env_var

> <EnvVar> update_env_var(service_id, env_var_key, add_update_env_var_input)

Add or update environment variable

Add or update a particular environment variable for a particular service.  This only applies to environment variables set directly on the service, not to environment variables in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
env_var_key = 'env_var_key_example' # String | The name of the environment variable
add_update_env_var_input = RenderAPI::EnvVarGenerateValue.new({generate_value: false}) # AddUpdateEnvVarInput | 

begin
  # Add or update environment variable
  result = api_instance.update_env_var(service_id, env_var_key, add_update_env_var_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_env_var: #{e}"
end
```

#### Using the update_env_var_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnvVar>, Integer, Hash)> update_env_var_with_http_info(service_id, env_var_key, add_update_env_var_input)

```ruby
begin
  # Add or update environment variable
  data, status_code, headers = api_instance.update_env_var_with_http_info(service_id, env_var_key, add_update_env_var_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnvVar>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_env_var_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **env_var_key** | **String** | The name of the environment variable |  |
| **add_update_env_var_input** | [**AddUpdateEnvVarInput**](AddUpdateEnvVarInput.md) |  |  |

### Return type

[**EnvVar**](EnvVar.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_env_vars_for_service

> <Array<EnvVarWithCursor>> update_env_vars_for_service(service_id, update_env_vars_for_service_request_inner)

Update environment variables

Replace all environment variables for a service with the provided list of environment variables.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
update_env_vars_for_service_request_inner = [RenderAPI::UpdateEnvVarsForServiceRequestInnerOneOf.new({key: 'key_example', value: 'value_example'})] # Array<UpdateEnvVarsForServiceRequestInner> | 

begin
  # Update environment variables
  result = api_instance.update_env_vars_for_service(service_id, update_env_vars_for_service_request_inner)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_env_vars_for_service: #{e}"
end
```

#### Using the update_env_vars_for_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<EnvVarWithCursor>>, Integer, Hash)> update_env_vars_for_service_with_http_info(service_id, update_env_vars_for_service_request_inner)

```ruby
begin
  # Update environment variables
  data, status_code, headers = api_instance.update_env_vars_for_service_with_http_info(service_id, update_env_vars_for_service_request_inner)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<EnvVarWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_env_vars_for_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **update_env_vars_for_service_request_inner** | [**Array&lt;UpdateEnvVarsForServiceRequestInner&gt;**](UpdateEnvVarsForServiceRequestInner.md) |  |  |

### Return type

[**Array&lt;EnvVarWithCursor&gt;**](EnvVarWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_secret_files_for_service

> <Array<SecretFileWithCursor>> update_secret_files_for_service(service_id, update_secret_files_for_service_request_inner)

Update secret files

Replace all secret files for a service with the provided list of secret files.  **Any of the service's existing secret files not included in this request will be deleted.**  This only applies to secret files set directly on the service, not to secret files in a linked environment group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
update_secret_files_for_service_request_inner = [RenderAPI::UpdateSecretFilesForServiceRequestInner.new({name: 'name_example', content: 'content_example'})] # Array<UpdateSecretFilesForServiceRequestInner> | 

begin
  # Update secret files
  result = api_instance.update_secret_files_for_service(service_id, update_secret_files_for_service_request_inner)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_secret_files_for_service: #{e}"
end
```

#### Using the update_secret_files_for_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SecretFileWithCursor>>, Integer, Hash)> update_secret_files_for_service_with_http_info(service_id, update_secret_files_for_service_request_inner)

```ruby
begin
  # Update secret files
  data, status_code, headers = api_instance.update_secret_files_for_service_with_http_info(service_id, update_secret_files_for_service_request_inner)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SecretFileWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_secret_files_for_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **update_secret_files_for_service_request_inner** | [**Array&lt;UpdateSecretFilesForServiceRequestInner&gt;**](UpdateSecretFilesForServiceRequestInner.md) |  |  |

### Return type

[**Array&lt;SecretFileWithCursor&gt;**](SecretFileWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_service

> <Service> update_service(service_id, service_patch)

Update service

Update the service with the provided ID.  400 with `code: build_source_region_mismatch` if `buildSourceId` names a git-backed Build Source in a different region than the service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesApi.new
service_id = 'service_id_example' # String | The ID of the service
service_patch = RenderAPI::ServicePATCH.new # ServicePATCH | 

begin
  # Update service
  result = api_instance.update_service(service_id, service_patch)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_service: #{e}"
end
```

#### Using the update_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Service>, Integer, Hash)> update_service_with_http_info(service_id, service_patch)

```ruby
begin
  # Update service
  data, status_code, headers = api_instance.update_service_with_http_info(service_id, service_patch)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Service>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesApi->update_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **service_patch** | [**ServicePATCH**](ServicePATCH.md) |  |  |

### Return type

[**Service**](Service.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

