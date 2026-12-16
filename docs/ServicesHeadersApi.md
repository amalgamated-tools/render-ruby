# RenderAPI::ServicesHeadersApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_headers**](ServicesHeadersApi.md#add_headers) | **POST** /services/{serviceId}/headers | Add header rule |
| [**delete_header**](ServicesHeadersApi.md#delete_header) | **DELETE** /services/{serviceId}/headers/{headerId} | Delete header rule |
| [**list_headers**](ServicesHeadersApi.md#list_headers) | **GET** /services/{serviceId}/headers | List header rules |
| [**update_headers**](ServicesHeadersApi.md#update_headers) | **PUT** /services/{serviceId}/headers | Replace header rules |


## add_headers

> <Header> add_headers(service_id, header_input)

Add header rule

Add a response header rule to the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesHeadersApi.new
service_id = 'service_id_example' # String | The ID of the service
header_input = RenderAPI::HeaderInput.new({path: '/static/*', name: 'Cache-Control', value: 'public, max-age=604800'}) # HeaderInput | 

begin
  # Add header rule
  result = api_instance.add_headers(service_id, header_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->add_headers: #{e}"
end
```

#### Using the add_headers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Header>, Integer, Hash)> add_headers_with_http_info(service_id, header_input)

```ruby
begin
  # Add header rule
  data, status_code, headers = api_instance.add_headers_with_http_info(service_id, header_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Header>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->add_headers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **header_input** | [**HeaderInput**](HeaderInput.md) |  |  |

### Return type

[**Header**](Header.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_header

> delete_header(service_id, header_id)

Delete header rule

Delete a particular response header rule for a particular service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesHeadersApi.new
service_id = 'service_id_example' # String | The ID of the service
header_id = 'header_id_example' # String | The id of the header

begin
  # Delete header rule
  api_instance.delete_header(service_id, header_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->delete_header: #{e}"
end
```

#### Using the delete_header_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_header_with_http_info(service_id, header_id)

```ruby
begin
  # Delete header rule
  data, status_code, headers = api_instance.delete_header_with_http_info(service_id, header_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->delete_header_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **header_id** | **String** | The id of the header |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_headers

> <Array<HeaderWithCursor>> list_headers(service_id, opts)

List header rules

List a particular service's response header rules that match the provided filters. If no filters are provided, all rules for the service are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesHeadersApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  path: ['inner_example'], # Array<String> | Filter for specific paths that headers apply to
  name: ['inner_example'], # Array<String> | Filter for header names
  value: ['inner_example'], # Array<String> | Filter for header values
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List header rules
  result = api_instance.list_headers(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->list_headers: #{e}"
end
```

#### Using the list_headers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<HeaderWithCursor>>, Integer, Hash)> list_headers_with_http_info(service_id, opts)

```ruby
begin
  # List header rules
  data, status_code, headers = api_instance.list_headers_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<HeaderWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->list_headers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **path** | [**Array&lt;String&gt;**](String.md) | Filter for specific paths that headers apply to | [optional] |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter for header names | [optional] |
| **value** | [**Array&lt;String&gt;**](String.md) | Filter for header values | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;HeaderWithCursor&gt;**](HeaderWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_headers

> <Array<Header>> update_headers(service_id, header_input)

Replace header rules

Replace all header rules for a particular service with the provided list.  **This deletes all existing header rules for the service that aren't included in the request.** 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesHeadersApi.new
service_id = 'service_id_example' # String | The ID of the service
header_input = [RenderAPI::HeaderInput.new({path: '/static/*', name: 'Cache-Control', value: 'public, max-age=604800'})] # Array<HeaderInput> | 

begin
  # Replace header rules
  result = api_instance.update_headers(service_id, header_input)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->update_headers: #{e}"
end
```

#### Using the update_headers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<Header>>, Integer, Hash)> update_headers_with_http_info(service_id, header_input)

```ruby
begin
  # Replace header rules
  data, status_code, headers = api_instance.update_headers_with_http_info(service_id, header_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<Header>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesHeadersApi->update_headers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **header_input** | [**Array&lt;HeaderInput&gt;**](HeaderInput.md) |  |  |

### Return type

[**Array&lt;Header&gt;**](Header.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

