# RenderAPI::BlueprintsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**disconnect_blueprint**](BlueprintsApi.md#disconnect_blueprint) | **DELETE** /blueprints/{blueprintId} | Disconnect Blueprint |
| [**list_blueprint_syncs**](BlueprintsApi.md#list_blueprint_syncs) | **GET** /blueprints/{blueprintId}/syncs | List Blueprint syncs |
| [**list_blueprints**](BlueprintsApi.md#list_blueprints) | **GET** /blueprints | List Blueprints |
| [**retrieve_blueprint**](BlueprintsApi.md#retrieve_blueprint) | **GET** /blueprints/{blueprintId} | Retrieve Blueprint |
| [**update_blueprint**](BlueprintsApi.md#update_blueprint) | **PATCH** /blueprints/{blueprintId} | Update Blueprint |
| [**validate_blueprint**](BlueprintsApi.md#validate_blueprint) | **POST** /blueprints/validate | Validate Blueprint |


## disconnect_blueprint

> disconnect_blueprint(blueprint_id)

Disconnect Blueprint

Disconnect the Blueprint with the provided ID.  Disconnecting a Blueprint stops automatic resource syncing via the associated `render.yaml` file. It does not _delete_ any services or other resources that were managed by the blueprint. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BlueprintsApi.new
blueprint_id = 'exs-cph1rs3idesc73a2b2mg' # String | The ID of the Blueprint

begin
  # Disconnect Blueprint
  api_instance.disconnect_blueprint(blueprint_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->disconnect_blueprint: #{e}"
end
```

#### Using the disconnect_blueprint_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> disconnect_blueprint_with_http_info(blueprint_id)

```ruby
begin
  # Disconnect Blueprint
  data, status_code, headers = api_instance.disconnect_blueprint_with_http_info(blueprint_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->disconnect_blueprint_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **blueprint_id** | **String** | The ID of the Blueprint |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_blueprint_syncs

> <Array<SyncWithCursor>> list_blueprint_syncs(blueprint_id, opts)

List Blueprint syncs

List syncs for the Blueprint with the provided ID. Syncs that are planned but not yet approved (in the `created` state) are not included. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BlueprintsApi.new
blueprint_id = 'exs-cph1rs3idesc73a2b2mg' # String | The ID of the Blueprint
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List Blueprint syncs
  result = api_instance.list_blueprint_syncs(blueprint_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->list_blueprint_syncs: #{e}"
end
```

#### Using the list_blueprint_syncs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SyncWithCursor>>, Integer, Hash)> list_blueprint_syncs_with_http_info(blueprint_id, opts)

```ruby
begin
  # List Blueprint syncs
  data, status_code, headers = api_instance.list_blueprint_syncs_with_http_info(blueprint_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SyncWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->list_blueprint_syncs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **blueprint_id** | **String** | The ID of the Blueprint |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;SyncWithCursor&gt;**](SyncWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_blueprints

> <Array<BlueprintWithCursor>> list_blueprints(opts)

List Blueprints

List Blueprints for the specified workspaces. If no workspaces are provided, returns all Blueprints the API key has access to. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BlueprintsApi.new
opts = {
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List Blueprints
  result = api_instance.list_blueprints(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->list_blueprints: #{e}"
end
```

#### Using the list_blueprints_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<BlueprintWithCursor>>, Integer, Hash)> list_blueprints_with_http_info(opts)

```ruby
begin
  # List Blueprints
  data, status_code, headers = api_instance.list_blueprints_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<BlueprintWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->list_blueprints_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;BlueprintWithCursor&gt;**](BlueprintWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_blueprint

> <RetrieveBlueprint200Response> retrieve_blueprint(blueprint_id)

Retrieve Blueprint

Retrieve the Blueprint with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BlueprintsApi.new
blueprint_id = 'exs-cph1rs3idesc73a2b2mg' # String | The ID of the Blueprint

begin
  # Retrieve Blueprint
  result = api_instance.retrieve_blueprint(blueprint_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->retrieve_blueprint: #{e}"
end
```

#### Using the retrieve_blueprint_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveBlueprint200Response>, Integer, Hash)> retrieve_blueprint_with_http_info(blueprint_id)

```ruby
begin
  # Retrieve Blueprint
  data, status_code, headers = api_instance.retrieve_blueprint_with_http_info(blueprint_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveBlueprint200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->retrieve_blueprint_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **blueprint_id** | **String** | The ID of the Blueprint |  |

### Return type

[**RetrieveBlueprint200Response**](RetrieveBlueprint200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_blueprint

> <UpdateBlueprint200Response> update_blueprint(blueprint_id, update_blueprint_request)

Update Blueprint

Update the Blueprint with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BlueprintsApi.new
blueprint_id = 'exs-cph1rs3idesc73a2b2mg' # String | The ID of the Blueprint
update_blueprint_request = RenderAPI::UpdateBlueprintRequest.new # UpdateBlueprintRequest | 

begin
  # Update Blueprint
  result = api_instance.update_blueprint(blueprint_id, update_blueprint_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->update_blueprint: #{e}"
end
```

#### Using the update_blueprint_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateBlueprint200Response>, Integer, Hash)> update_blueprint_with_http_info(blueprint_id, update_blueprint_request)

```ruby
begin
  # Update Blueprint
  data, status_code, headers = api_instance.update_blueprint_with_http_info(blueprint_id, update_blueprint_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateBlueprint200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->update_blueprint_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **blueprint_id** | **String** | The ID of the Blueprint |  |
| **update_blueprint_request** | [**UpdateBlueprintRequest**](UpdateBlueprintRequest.md) |  |  |

### Return type

[**UpdateBlueprint200Response**](UpdateBlueprint200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## validate_blueprint

> <ValidateBlueprint200Response> validate_blueprint(owner_id, file)

Validate Blueprint

Validate a `render.yaml` Blueprint file without creating or modifying any resources. This endpoint checks the syntax and structure of the Blueprint, validates that all required fields are present, and returns a plan indicating the resources that would be created.  Requests to this endpoint use `Content-Type: multipart/form-data`. The request body (including the Blueprint file) cannot exceed 10MB in size. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::BlueprintsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to validate against. Obtain your workspace ID from its Settings page in the Render Dashboard.
file = File.new('/path/to/some/file') # File | The render.yaml file to validate, as a binary file.

begin
  # Validate Blueprint
  result = api_instance.validate_blueprint(owner_id, file)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->validate_blueprint: #{e}"
end
```

#### Using the validate_blueprint_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ValidateBlueprint200Response>, Integer, Hash)> validate_blueprint_with_http_info(owner_id, file)

```ruby
begin
  # Validate Blueprint
  data, status_code, headers = api_instance.validate_blueprint_with_http_info(owner_id, file)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ValidateBlueprint200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling BlueprintsApi->validate_blueprint_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to validate against. Obtain your workspace ID from its Settings page in the Render Dashboard. |  |
| **file** | **File** | The render.yaml file to validate, as a binary file. |  |

### Return type

[**ValidateBlueprint200Response**](ValidateBlueprint200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json

