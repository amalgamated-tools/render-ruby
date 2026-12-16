# RenderAPI::ServicesRoutesApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_route**](ServicesRoutesApi.md#add_route) | **POST** /services/{serviceId}/routes | Add redirect/rewrite rules |
| [**delete_route**](ServicesRoutesApi.md#delete_route) | **DELETE** /services/{serviceId}/routes/{routeId} | Delete redirect/rewrite rule |
| [**list_routes**](ServicesRoutesApi.md#list_routes) | **GET** /services/{serviceId}/routes | List redirect/rewrite rules |
| [**patch_route**](ServicesRoutesApi.md#patch_route) | **PATCH** /services/{serviceId}/routes/{routeId} | Update redirect/rewrite rule priority |
| [**put_routes**](ServicesRoutesApi.md#put_routes) | **PUT** /services/{serviceId}/routes | Update redirect/rewrite rules |


## add_route

> <Route> add_route(service_id, route_post)

Add redirect/rewrite rules

Add redirect/rewrite rules to the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesRoutesApi.new
service_id = 'service_id_example' # String | The ID of the service
route_post = RenderAPI::RoutePost.new({type: RenderAPI::RouteType::REDIRECT, source: '/:bar/foo', destination: '/foo/:bar'}) # RoutePost | 

begin
  # Add redirect/rewrite rules
  result = api_instance.add_route(service_id, route_post)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->add_route: #{e}"
end
```

#### Using the add_route_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Route>, Integer, Hash)> add_route_with_http_info(service_id, route_post)

```ruby
begin
  # Add redirect/rewrite rules
  data, status_code, headers = api_instance.add_route_with_http_info(service_id, route_post)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Route>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->add_route_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **route_post** | [**RoutePost**](RoutePost.md) |  |  |

### Return type

[**Route**](Route.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_route

> delete_route(service_id, route_id)

Delete redirect/rewrite rule

Delete a particular redirect/rewrite rule for a particular service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesRoutesApi.new
service_id = 'service_id_example' # String | The ID of the service
route_id = 'route_id_example' # String | The id of the route

begin
  # Delete redirect/rewrite rule
  api_instance.delete_route(service_id, route_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->delete_route: #{e}"
end
```

#### Using the delete_route_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_route_with_http_info(service_id, route_id)

```ruby
begin
  # Delete redirect/rewrite rule
  data, status_code, headers = api_instance.delete_route_with_http_info(service_id, route_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->delete_route_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **route_id** | **String** | The id of the route |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_routes

> <Array<RouteWithCursor>> list_routes(service_id, opts)

List redirect/rewrite rules

List a particular service's redirect/rewrite rules that match the provided filters. If no filters are provided, all rules for the service are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesRoutesApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  type: ['redirect'], # Array<String> | Filter for the type of route rule
  source: ['inner_example'], # Array<String> | Filter for the source path of the route
  destination: ['inner_example'], # Array<String> | Filter for the destination path of the route
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List redirect/rewrite rules
  result = api_instance.list_routes(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->list_routes: #{e}"
end
```

#### Using the list_routes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<RouteWithCursor>>, Integer, Hash)> list_routes_with_http_info(service_id, opts)

```ruby
begin
  # List redirect/rewrite rules
  data, status_code, headers = api_instance.list_routes_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<RouteWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->list_routes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **type** | [**Array&lt;String&gt;**](String.md) | Filter for the type of route rule | [optional] |
| **source** | [**Array&lt;String&gt;**](String.md) | Filter for the source path of the route | [optional] |
| **destination** | [**Array&lt;String&gt;**](String.md) | Filter for the destination path of the route | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;RouteWithCursor&gt;**](RouteWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## patch_route

> <Route> patch_route(service_id, route_id, route_patch)

Update redirect/rewrite rule priority

Update the priority for a particular redirect/rewrite rule.  To apply redirect/rewrite rules to an incoming request, Render starts from the rule with priority `0` and applies the first encountered rule that matches the request's path (if any).  Render increments the priority of other rules by `1` as necessary to make space for the updated rule. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesRoutesApi.new
service_id = 'service_id_example' # String | The ID of the service
route_id = 'route_id_example' # String | The id of the route
route_patch = RenderAPI::RoutePatch.new({priority: 37}) # RoutePatch | 

begin
  # Update redirect/rewrite rule priority
  result = api_instance.patch_route(service_id, route_id, route_patch)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->patch_route: #{e}"
end
```

#### Using the patch_route_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Route>, Integer, Hash)> patch_route_with_http_info(service_id, route_id, route_patch)

```ruby
begin
  # Update redirect/rewrite rule priority
  data, status_code, headers = api_instance.patch_route_with_http_info(service_id, route_id, route_patch)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Route>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->patch_route_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **route_id** | **String** | The id of the route |  |
| **route_patch** | [**RoutePatch**](RoutePatch.md) |  |  |

### Return type

[**Route**](Route.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## put_routes

> <Array<Route>> put_routes(service_id, route_put)

Update redirect/rewrite rules

Replace all redirect/rewrite rules for a particular service with the provided list.  **This deletes all existing redirect/rewrite rules for the service that aren't included in the request.**  Rule priority is assigned according to list order (the first rule in the list has the highest priority). 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesRoutesApi.new
service_id = 'service_id_example' # String | The ID of the service
route_put = [RenderAPI::RoutePut.new({type: RenderAPI::RouteType::REDIRECT, source: '/:bar/foo', destination: '/foo/:bar'})] # Array<RoutePut> | 

begin
  # Update redirect/rewrite rules
  result = api_instance.put_routes(service_id, route_put)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->put_routes: #{e}"
end
```

#### Using the put_routes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<Route>>, Integer, Hash)> put_routes_with_http_info(service_id, route_put)

```ruby
begin
  # Update redirect/rewrite rules
  data, status_code, headers = api_instance.put_routes_with_http_info(service_id, route_put)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<Route>>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesRoutesApi->put_routes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **route_put** | [**Array&lt;RoutePut&gt;**](RoutePut.md) |  |  |

### Return type

[**Array&lt;Route&gt;**](Route.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

