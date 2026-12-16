# RenderAPI::MaintenanceApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**list_maintenance**](MaintenanceApi.md#list_maintenance) | **GET** /maintenance | List maintenance runs |
| [**retrieve_maintenance**](MaintenanceApi.md#retrieve_maintenance) | **GET** /maintenance/{maintenanceRunID} | Retrieve maintenance run |
| [**trigger_maintenance**](MaintenanceApi.md#trigger_maintenance) | **POST** /maintenance/{maintenanceRunID}/trigger | Trigger maintenance run |
| [**update_maintenance**](MaintenanceApi.md#update_maintenance) | **PATCH** /maintenance/{maintenanceRunID} | Update maintenance run |


## list_maintenance

> <Array<ListMaintenance200ResponseInner>> list_maintenance(opts)

List maintenance runs

List scheduled and/or recent maintenance runs for specified resources. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MaintenanceApi.new
opts = {
  resource_id: ['inner_example'], # Array<String> | 
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  state: ['scheduled'] # Array<String> | 
}

begin
  # List maintenance runs
  result = api_instance.list_maintenance(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->list_maintenance: #{e}"
end
```

#### Using the list_maintenance_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListMaintenance200ResponseInner>>, Integer, Hash)> list_maintenance_with_http_info(opts)

```ruby
begin
  # List maintenance runs
  data, status_code, headers = api_instance.list_maintenance_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListMaintenance200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->list_maintenance_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **resource_id** | [**Array&lt;String&gt;**](String.md) |  | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **state** | [**Array&lt;String&gt;**](String.md) |  | [optional] |

### Return type

[**Array&lt;ListMaintenance200ResponseInner&gt;**](ListMaintenance200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_maintenance

> <ListMaintenance200ResponseInner> retrieve_maintenance(maintenance_run_id)

Retrieve maintenance run

Retrieve the maintenance run with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MaintenanceApi.new
maintenance_run_id = 'mrn-cph1rs3idesc73a2b2mg' # String | 

begin
  # Retrieve maintenance run
  result = api_instance.retrieve_maintenance(maintenance_run_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->retrieve_maintenance: #{e}"
end
```

#### Using the retrieve_maintenance_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListMaintenance200ResponseInner>, Integer, Hash)> retrieve_maintenance_with_http_info(maintenance_run_id)

```ruby
begin
  # Retrieve maintenance run
  data, status_code, headers = api_instance.retrieve_maintenance_with_http_info(maintenance_run_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListMaintenance200ResponseInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->retrieve_maintenance_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **maintenance_run_id** | **String** |  |  |

### Return type

[**ListMaintenance200ResponseInner**](ListMaintenance200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## trigger_maintenance

> trigger_maintenance(maintenance_run_id)

Trigger maintenance run

Trigger the scheduled maintenance run with the provided ID.  Triggering maintenance is asynchronous. To check whether maintenance has started, use the [Retrieve maintenance run](https://api-docs.render.com/reference/retrieve-maintenance) endpoint.  As maintenance progresses, the run's `state` will change from `scheduled` to other values, such as `in_progress` and `succeeded`. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MaintenanceApi.new
maintenance_run_id = 'mrn-cph1rs3idesc73a2b2mg' # String | 

begin
  # Trigger maintenance run
  api_instance.trigger_maintenance(maintenance_run_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->trigger_maintenance: #{e}"
end
```

#### Using the trigger_maintenance_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> trigger_maintenance_with_http_info(maintenance_run_id)

```ruby
begin
  # Trigger maintenance run
  data, status_code, headers = api_instance.trigger_maintenance_with_http_info(maintenance_run_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->trigger_maintenance_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **maintenance_run_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_maintenance

> update_maintenance(maintenance_run_id, update_maintenance_request)

Update maintenance run

Update the maintenance run with the provided ID.  Updates from this endpoint are asynchronous. To check your update's status, use the [Retrieve maintenance run](https://api-docs.render.com/reference/retrieve-maintenance) endpoint. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::MaintenanceApi.new
maintenance_run_id = 'mrn-cph1rs3idesc73a2b2mg' # String | 
update_maintenance_request = RenderAPI::UpdateMaintenanceRequest.new # UpdateMaintenanceRequest | 

begin
  # Update maintenance run
  api_instance.update_maintenance(maintenance_run_id, update_maintenance_request)
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->update_maintenance: #{e}"
end
```

#### Using the update_maintenance_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> update_maintenance_with_http_info(maintenance_run_id, update_maintenance_request)

```ruby
begin
  # Update maintenance run
  data, status_code, headers = api_instance.update_maintenance_with_http_info(maintenance_run_id, update_maintenance_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling MaintenanceApi->update_maintenance_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **maintenance_run_id** | **String** |  |  |
| **update_maintenance_request** | [**UpdateMaintenanceRequest**](UpdateMaintenanceRequest.md) |  |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

