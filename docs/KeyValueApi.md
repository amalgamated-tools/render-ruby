# RenderAPI::KeyValueApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_key_value**](KeyValueApi.md#create_key_value) | **POST** /key-value | Create Key Value instance |
| [**delete_key_value**](KeyValueApi.md#delete_key_value) | **DELETE** /key-value/{redisId} | Delete Key Value instance |
| [**list_key_value**](KeyValueApi.md#list_key_value) | **GET** /key-value | List Key Value instances |
| [**resume_key_value**](KeyValueApi.md#resume_key_value) | **POST** /key-value/{redisId}/resume | Resume Key Value instance |
| [**retrieve_key_value**](KeyValueApi.md#retrieve_key_value) | **GET** /key-value/{redisId} | Retrieve Key Value instance |
| [**retrieve_key_value_connection_info**](KeyValueApi.md#retrieve_key_value_connection_info) | **GET** /key-value/{redisId}/connection-info | Retrieve Key Value connection info |
| [**suspend_key_value**](KeyValueApi.md#suspend_key_value) | **POST** /key-value/{redisId}/suspend | Suspend Key Value instance |
| [**update_key_value**](KeyValueApi.md#update_key_value) | **PATCH** /key-value/{redisId} | Update Key Value instance |


## create_key_value

> <KeyValueDetail> create_key_value(key_value_post_input)

Create Key Value instance

Create a new Key Value instance. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
key_value_post_input = RenderAPI::KeyValuePOSTInput.new({name: 'name_example', owner_id: 'owner_id_example', plan: RenderAPI::KeyValuePlan::FREE}) # KeyValuePOSTInput | 

begin
  # Create Key Value instance
  result = api_instance.create_key_value(key_value_post_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->create_key_value: #{e}"
end
```

#### Using the create_key_value_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KeyValueDetail>, Integer, Hash)> create_key_value_with_http_info(key_value_post_input)

```ruby
begin
  # Create Key Value instance
  data, status_code, headers = api_instance.create_key_value_with_http_info(key_value_post_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KeyValueDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->create_key_value_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key_value_post_input** | [**KeyValuePOSTInput**](KeyValuePOSTInput.md) |  |  |

### Return type

[**KeyValueDetail**](KeyValueDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_key_value

> delete_key_value(redis_id)

Delete Key Value instance

Delete a Key Value instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Delete Key Value instance
  api_instance.delete_key_value(redis_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->delete_key_value: #{e}"
end
```

#### Using the delete_key_value_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_key_value_with_http_info(redis_id)

```ruby
begin
  # Delete Key Value instance
  data, status_code, headers = api_instance.delete_key_value_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->delete_key_value_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_key_value

> <Array<KeyValueWithCursor>> list_key_value(opts)

List Key Value instances

List Key Value instances matching the provided filters. If no filters are provided, all Key Value instances are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
opts = {
  name: ['inner_example'], # Array<String> | Filter by name
  region: [RenderAPI::Region::FRANKFURT], # Array<Region> | Filter by resource region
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
  # List Key Value instances
  result = api_instance.list_key_value(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->list_key_value: #{e}"
end
```

#### Using the list_key_value_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<KeyValueWithCursor>>, Integer, Hash)> list_key_value_with_http_info(opts)

```ruby
begin
  # List Key Value instances
  data, status_code, headers = api_instance.list_key_value_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<KeyValueWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->list_key_value_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **region** | [**Array&lt;Region&gt;**](Region.md) | Filter by resource region | [optional] |
| **created_before** | **Time** | Filter for resources created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for resources created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **environment_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources that belong to an environment | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;KeyValueWithCursor&gt;**](KeyValueWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## resume_key_value

> resume_key_value(redis_id)

Resume Key Value instance

Resume a Key Value instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Resume Key Value instance
  api_instance.resume_key_value(redis_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->resume_key_value: #{e}"
end
```

#### Using the resume_key_value_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> resume_key_value_with_http_info(redis_id)

```ruby
begin
  # Resume Key Value instance
  data, status_code, headers = api_instance.resume_key_value_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->resume_key_value_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_key_value

> <KeyValueDetail> retrieve_key_value(redis_id)

Retrieve Key Value instance

Retrieve a Key Value instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Retrieve Key Value instance
  result = api_instance.retrieve_key_value(redis_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->retrieve_key_value: #{e}"
end
```

#### Using the retrieve_key_value_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KeyValueDetail>, Integer, Hash)> retrieve_key_value_with_http_info(redis_id)

```ruby
begin
  # Retrieve Key Value instance
  data, status_code, headers = api_instance.retrieve_key_value_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KeyValueDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->retrieve_key_value_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |

### Return type

[**KeyValueDetail**](KeyValueDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_key_value_connection_info

> <KeyValueConnectionInfo> retrieve_key_value_connection_info(redis_id)

Retrieve Key Value connection info

Retrieve connection info for a Key Value instance by ID. Connection info includes sensitive information. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Retrieve Key Value connection info
  result = api_instance.retrieve_key_value_connection_info(redis_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->retrieve_key_value_connection_info: #{e}"
end
```

#### Using the retrieve_key_value_connection_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KeyValueConnectionInfo>, Integer, Hash)> retrieve_key_value_connection_info_with_http_info(redis_id)

```ruby
begin
  # Retrieve Key Value connection info
  data, status_code, headers = api_instance.retrieve_key_value_connection_info_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KeyValueConnectionInfo>
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->retrieve_key_value_connection_info_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |

### Return type

[**KeyValueConnectionInfo**](KeyValueConnectionInfo.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## suspend_key_value

> suspend_key_value(redis_id)

Suspend Key Value instance

Suspend a Key Value instance by ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Suspend Key Value instance
  api_instance.suspend_key_value(redis_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->suspend_key_value: #{e}"
end
```

#### Using the suspend_key_value_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> suspend_key_value_with_http_info(redis_id)

```ruby
begin
  # Suspend Key Value instance
  data, status_code, headers = api_instance.suspend_key_value_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->suspend_key_value_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_key_value

> <KeyValueDetail> update_key_value(redis_id, key_value_patch_input)

Update Key Value instance

Update a Key Value instance by ID. Note that changing your plan, max memory policy, or persistence mode will restart your Key Value instance. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::KeyValueApi.new
redis_id = 'redis_id_example' # String | 
key_value_patch_input = RenderAPI::KeyValuePATCHInput.new # KeyValuePATCHInput | 

begin
  # Update Key Value instance
  result = api_instance.update_key_value(redis_id, key_value_patch_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->update_key_value: #{e}"
end
```

#### Using the update_key_value_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KeyValueDetail>, Integer, Hash)> update_key_value_with_http_info(redis_id, key_value_patch_input)

```ruby
begin
  # Update Key Value instance
  data, status_code, headers = api_instance.update_key_value_with_http_info(redis_id, key_value_patch_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KeyValueDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling KeyValueApi->update_key_value_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |
| **key_value_patch_input** | [**KeyValuePATCHInput**](KeyValuePATCHInput.md) |  |  |

### Return type

[**KeyValueDetail**](KeyValueDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

