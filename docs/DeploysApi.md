# RenderAPI::DeploysApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_deploy**](DeploysApi.md#cancel_deploy) | **POST** /services/{serviceId}/deploys/{deployId}/cancel | Cancel deploy |
| [**create_deploy**](DeploysApi.md#create_deploy) | **POST** /services/{serviceId}/deploys | Trigger deploy |
| [**list_deploys**](DeploysApi.md#list_deploys) | **GET** /services/{serviceId}/deploys | List deploys |
| [**retrieve_deploy**](DeploysApi.md#retrieve_deploy) | **GET** /services/{serviceId}/deploys/{deployId} | Retrieve deploy |
| [**rollback_deploy**](DeploysApi.md#rollback_deploy) | **POST** /services/{serviceId}/rollback | Roll back deploy |


## cancel_deploy

> <Deploy> cancel_deploy(service_id, deploy_id)

Cancel deploy

Cancel an in-progress deploy for a service.  Not supported for cron jobs. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DeploysApi.new
service_id = 'service_id_example' # String | The ID of the service
deploy_id = 'deploy_id_example' # String | The ID of the deploy

begin
  # Cancel deploy
  result = api_instance.cancel_deploy(service_id, deploy_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->cancel_deploy: #{e}"
end
```

#### Using the cancel_deploy_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Deploy>, Integer, Hash)> cancel_deploy_with_http_info(service_id, deploy_id)

```ruby
begin
  # Cancel deploy
  data, status_code, headers = api_instance.cancel_deploy_with_http_info(service_id, deploy_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Deploy>
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->cancel_deploy_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **deploy_id** | **String** | The ID of the deploy |  |

### Return type

[**Deploy**](Deploy.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_deploy

> <Deploy> create_deploy(service_id, create_deploy_request)

Trigger deploy

Trigger a deploy for the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DeploysApi.new
service_id = 'service_id_example' # String | The ID of the service
create_deploy_request = RenderAPI::CreateDeployRequest.new # CreateDeployRequest | 

begin
  # Trigger deploy
  result = api_instance.create_deploy(service_id, create_deploy_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->create_deploy: #{e}"
end
```

#### Using the create_deploy_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Deploy>, Integer, Hash)> create_deploy_with_http_info(service_id, create_deploy_request)

```ruby
begin
  # Trigger deploy
  data, status_code, headers = api_instance.create_deploy_with_http_info(service_id, create_deploy_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Deploy>
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->create_deploy_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **create_deploy_request** | [**CreateDeployRequest**](CreateDeployRequest.md) |  |  |

### Return type

[**Deploy**](Deploy.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## list_deploys

> <Array<DeployWithCursor>> list_deploys(service_id, opts)

List deploys

List deploys matching the provided filters. If no filters are provided, all deploys for the service are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DeploysApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  status: [RenderAPI::DeployStatus::CREATED], # Array<DeployStatus> | Filter for deploys with the specified statuses
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for deploys created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for deploys created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for deploys updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for deploys updated after a certain time (specified as an ISO 8601 timestamp)
  finished_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for deploys finished before a certain time (specified as an ISO 8601 timestamp)
  finished_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for deploys finished after a certain time (specified as an ISO 8601 timestamp)
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List deploys
  result = api_instance.list_deploys(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->list_deploys: #{e}"
end
```

#### Using the list_deploys_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<DeployWithCursor>>, Integer, Hash)> list_deploys_with_http_info(service_id, opts)

```ruby
begin
  # List deploys
  data, status_code, headers = api_instance.list_deploys_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<DeployWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->list_deploys_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **status** | [**Array&lt;DeployStatus&gt;**](DeployStatus.md) | Filter for deploys with the specified statuses | [optional] |
| **created_before** | **Time** | Filter for deploys created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for deploys created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for deploys updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for deploys updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **finished_before** | **Time** | Filter for deploys finished before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **finished_after** | **Time** | Filter for deploys finished after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;DeployWithCursor&gt;**](DeployWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_deploy

> <Deploy> retrieve_deploy(service_id, deploy_id)

Retrieve deploy

Retrieve the details of a particular deploy for a particular service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DeploysApi.new
service_id = 'service_id_example' # String | The ID of the service
deploy_id = 'deploy_id_example' # String | The ID of the deploy

begin
  # Retrieve deploy
  result = api_instance.retrieve_deploy(service_id, deploy_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->retrieve_deploy: #{e}"
end
```

#### Using the retrieve_deploy_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Deploy>, Integer, Hash)> retrieve_deploy_with_http_info(service_id, deploy_id)

```ruby
begin
  # Retrieve deploy
  data, status_code, headers = api_instance.retrieve_deploy_with_http_info(service_id, deploy_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Deploy>
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->retrieve_deploy_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **deploy_id** | **String** | The ID of the deploy |  |

### Return type

[**Deploy**](Deploy.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## rollback_deploy

> <Deploy> rollback_deploy(service_id, rollback_deploy_request)

Roll back deploy

Trigger a rollback to a previous deploy of the specified service.  Triggering a rollback with this endpoint does not disable autodeploys for the service. This means an autodeploy might restore changes you had intentionally rolled back.  You can toggle autodeploys for your service with the [Update service](https://api-docs.render.com/reference/update-service) endpoint or in the Render Dashboard. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DeploysApi.new
service_id = 'service_id_example' # String | The ID of the service
rollback_deploy_request = RenderAPI::RollbackDeployRequest.new({deploy_id: 'deploy_id_example'}) # RollbackDeployRequest | 

begin
  # Roll back deploy
  result = api_instance.rollback_deploy(service_id, rollback_deploy_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->rollback_deploy: #{e}"
end
```

#### Using the rollback_deploy_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Deploy>, Integer, Hash)> rollback_deploy_with_http_info(service_id, rollback_deploy_request)

```ruby
begin
  # Roll back deploy
  data, status_code, headers = api_instance.rollback_deploy_with_http_info(service_id, rollback_deploy_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Deploy>
rescue RenderAPI::ApiError => e
  puts "Error when calling DeploysApi->rollback_deploy_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **rollback_deploy_request** | [**RollbackDeployRequest**](RollbackDeployRequest.md) |  |  |

### Return type

[**Deploy**](Deploy.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

