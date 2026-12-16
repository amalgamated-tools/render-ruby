# RenderAPI::RedisDeprecatedApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_redis**](RedisDeprecatedApi.md#create_redis) | **POST** /redis | Create Redis instance |
| [**delete_redis**](RedisDeprecatedApi.md#delete_redis) | **DELETE** /redis/{redisId} | Delete Redis instance |
| [**list_redis**](RedisDeprecatedApi.md#list_redis) | **GET** /redis | List Redis instances |
| [**resume_redis**](RedisDeprecatedApi.md#resume_redis) | **POST** /redis/{redisId}/resume | Resume Redis instance |
| [**retrieve_redis**](RedisDeprecatedApi.md#retrieve_redis) | **GET** /redis/{redisId} | Retrieve Redis instance |
| [**retrieve_redis_connection_info**](RedisDeprecatedApi.md#retrieve_redis_connection_info) | **GET** /redis/{redisId}/connection-info | Retrieve Redis connection info |
| [**suspend_redis**](RedisDeprecatedApi.md#suspend_redis) | **POST** /redis/{redisId}/suspend | Suspend Redis instance |
| [**update_redis**](RedisDeprecatedApi.md#update_redis) | **PATCH** /redis/{redisId} | Update Redis instance |


## create_redis

> <RedisDetail> create_redis(redis_post_input)

Create Redis instance

Create a new Redis instance. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
redis_post_input = RenderAPI::RedisPOSTInput.new({name: 'name_example', owner_id: 'owner_id_example', plan: RenderAPI::RedisPlan::RedisPlanFree}) # RedisPOSTInput | 

begin
  # Create Redis instance
  result = api_instance.create_redis(redis_post_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->create_redis: #{e}"
end
```

#### Using the create_redis_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RedisDetail>, Integer, Hash)> create_redis_with_http_info(redis_post_input)

```ruby
begin
  # Create Redis instance
  data, status_code, headers = api_instance.create_redis_with_http_info(redis_post_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RedisDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->create_redis_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_post_input** | [**RedisPOSTInput**](RedisPOSTInput.md) |  |  |

### Return type

[**RedisDetail**](RedisDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_redis

> delete_redis(redis_id)

Delete Redis instance

Delete a Redis instance by ID. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Delete Redis instance
  api_instance.delete_redis(redis_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->delete_redis: #{e}"
end
```

#### Using the delete_redis_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_redis_with_http_info(redis_id)

```ruby
begin
  # Delete Redis instance
  data, status_code, headers = api_instance.delete_redis_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->delete_redis_with_http_info: #{e}"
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


## list_redis

> <Array<RedisWithCursor>> list_redis(opts)

List Redis instances

List Redis instances matching the provided filters. If no filters are provided, all Redis instances are returned. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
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
  # List Redis instances
  result = api_instance.list_redis(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->list_redis: #{e}"
end
```

#### Using the list_redis_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<RedisWithCursor>>, Integer, Hash)> list_redis_with_http_info(opts)

```ruby
begin
  # List Redis instances
  data, status_code, headers = api_instance.list_redis_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<RedisWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->list_redis_with_http_info: #{e}"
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

[**Array&lt;RedisWithCursor&gt;**](RedisWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## resume_redis

> resume_redis(redis_id)

Resume Redis instance

Resume a Redis instance by ID. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Resume Redis instance
  api_instance.resume_redis(redis_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->resume_redis: #{e}"
end
```

#### Using the resume_redis_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> resume_redis_with_http_info(redis_id)

```ruby
begin
  # Resume Redis instance
  data, status_code, headers = api_instance.resume_redis_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->resume_redis_with_http_info: #{e}"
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


## retrieve_redis

> <RedisDetail> retrieve_redis(redis_id)

Retrieve Redis instance

Retrieve a Redis instance by ID. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Retrieve Redis instance
  result = api_instance.retrieve_redis(redis_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->retrieve_redis: #{e}"
end
```

#### Using the retrieve_redis_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RedisDetail>, Integer, Hash)> retrieve_redis_with_http_info(redis_id)

```ruby
begin
  # Retrieve Redis instance
  data, status_code, headers = api_instance.retrieve_redis_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RedisDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->retrieve_redis_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |

### Return type

[**RedisDetail**](RedisDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_redis_connection_info

> <RedisConnectionInfo> retrieve_redis_connection_info(redis_id)

Retrieve Redis connection info

Retrieve connection info for a Redis instance by ID. Connection info includes sensitive information. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Retrieve Redis connection info
  result = api_instance.retrieve_redis_connection_info(redis_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->retrieve_redis_connection_info: #{e}"
end
```

#### Using the retrieve_redis_connection_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RedisConnectionInfo>, Integer, Hash)> retrieve_redis_connection_info_with_http_info(redis_id)

```ruby
begin
  # Retrieve Redis connection info
  data, status_code, headers = api_instance.retrieve_redis_connection_info_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RedisConnectionInfo>
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->retrieve_redis_connection_info_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |

### Return type

[**RedisConnectionInfo**](RedisConnectionInfo.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## suspend_redis

> suspend_redis(redis_id)

Suspend Redis instance

Suspend a Redis instance by ID. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
redis_id = 'redis_id_example' # String | 

begin
  # Suspend Redis instance
  api_instance.suspend_redis(redis_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->suspend_redis: #{e}"
end
```

#### Using the suspend_redis_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> suspend_redis_with_http_info(redis_id)

```ruby
begin
  # Suspend Redis instance
  data, status_code, headers = api_instance.suspend_redis_with_http_info(redis_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->suspend_redis_with_http_info: #{e}"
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


## update_redis

> <RedisDetail> update_redis(redis_id, redis_patch_input)

Update Redis instance

Update a Redis instance by ID. This API is deprecated in favor of the Key Value API. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RedisDeprecatedApi.new
redis_id = 'redis_id_example' # String | 
redis_patch_input = RenderAPI::RedisPATCHInput.new # RedisPATCHInput | 

begin
  # Update Redis instance
  result = api_instance.update_redis(redis_id, redis_patch_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->update_redis: #{e}"
end
```

#### Using the update_redis_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RedisDetail>, Integer, Hash)> update_redis_with_http_info(redis_id, redis_patch_input)

```ruby
begin
  # Update Redis instance
  data, status_code, headers = api_instance.update_redis_with_http_info(redis_id, redis_patch_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RedisDetail>
rescue RenderAPI::ApiError => e
  puts "Error when calling RedisDeprecatedApi->update_redis_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redis_id** | **String** |  |  |
| **redis_patch_input** | [**RedisPATCHInput**](RedisPATCHInput.md) |  |  |

### Return type

[**RedisDetail**](RedisDetail.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

