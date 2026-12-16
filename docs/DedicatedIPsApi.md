# RenderAPI::DedicatedIPsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_dedicated_ip**](DedicatedIPsApi.md#create_dedicated_ip) | **POST** /dedicated-ips | Create dedicated IP set |
| [**delete_dedicated_ip**](DedicatedIPsApi.md#delete_dedicated_ip) | **DELETE** /dedicated-ips/{dedicatedIpId} | Delete dedicated IP set |
| [**list_dedicated_ips**](DedicatedIPsApi.md#list_dedicated_ips) | **GET** /dedicated-ips | List dedicated IPs |
| [**retrieve_dedicated_ip**](DedicatedIPsApi.md#retrieve_dedicated_ip) | **GET** /dedicated-ips/{dedicatedIpId} | Retrieve dedicated IP set |
| [**update_dedicated_ip**](DedicatedIPsApi.md#update_dedicated_ip) | **PATCH** /dedicated-ips/{dedicatedIpId} | Update dedicated IP set |


## create_dedicated_ip

> <DedicatedIP> create_dedicated_ip(dedicated_ippost)

Create dedicated IP set

Create a dedicated IP set. Provisioning an IP set is asynchronous. The response returns immediately with `status: CREATING` and `ips: []`. When provisioning completes, status changes to `RUNNING` and `ips` contains your assigned addresses.  If `environmentIds` is omitted or empty, this IP set applies to all services in the workspace in the selected region. Otherwise, it applies only to services in the listed environments in that region. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DedicatedIPsApi.new
dedicated_ippost = RenderAPI::DedicatedIPPOST.new({name: 'name_example', owner_id: 'owner_id_example', region: RenderAPI::Region::FRANKFURT}) # DedicatedIPPOST | 

begin
  # Create dedicated IP set
  result = api_instance.create_dedicated_ip(dedicated_ippost)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->create_dedicated_ip: #{e}"
end
```

#### Using the create_dedicated_ip_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DedicatedIP>, Integer, Hash)> create_dedicated_ip_with_http_info(dedicated_ippost)

```ruby
begin
  # Create dedicated IP set
  data, status_code, headers = api_instance.create_dedicated_ip_with_http_info(dedicated_ippost)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DedicatedIP>
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->create_dedicated_ip_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dedicated_ippost** | [**DedicatedIPPOST**](DedicatedIPPOST.md) |  |  |

### Return type

[**DedicatedIP**](DedicatedIP.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_dedicated_ip

> delete_dedicated_ip(dedicated_ip_id)

Delete dedicated IP set

Delete the dedicated IP set with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DedicatedIPsApi.new
dedicated_ip_id = 'dedicated_ip_id_example' # String | The ID of the dedicated IP set

begin
  # Delete dedicated IP set
  api_instance.delete_dedicated_ip(dedicated_ip_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->delete_dedicated_ip: #{e}"
end
```

#### Using the delete_dedicated_ip_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_dedicated_ip_with_http_info(dedicated_ip_id)

```ruby
begin
  # Delete dedicated IP set
  data, status_code, headers = api_instance.delete_dedicated_ip_with_http_info(dedicated_ip_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->delete_dedicated_ip_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dedicated_ip_id** | **String** | The ID of the dedicated IP set |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_dedicated_ips

> <Array<DedicatedIP>> list_dedicated_ips(owner_id, opts)

List dedicated IPs

List dedicated IP sets for a workspace. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DedicatedIPsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to list dedicated IP sets for.
opts = {
  environment_id: 'environment_id_example' # String | Filter dedicated IP sets limited to this environment. Excludes workspace-scoped dedicated IP sets.  The environment must belong to the workspace named by `ownerId`. 
}

begin
  # List dedicated IPs
  result = api_instance.list_dedicated_ips(owner_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->list_dedicated_ips: #{e}"
end
```

#### Using the list_dedicated_ips_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<DedicatedIP>>, Integer, Hash)> list_dedicated_ips_with_http_info(owner_id, opts)

```ruby
begin
  # List dedicated IPs
  data, status_code, headers = api_instance.list_dedicated_ips_with_http_info(owner_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<DedicatedIP>>
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->list_dedicated_ips_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to list dedicated IP sets for. |  |
| **environment_id** | **String** | Filter dedicated IP sets limited to this environment. Excludes workspace-scoped dedicated IP sets.  The environment must belong to the workspace named by &#x60;ownerId&#x60;.  | [optional] |

### Return type

[**Array&lt;DedicatedIP&gt;**](DedicatedIP.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_dedicated_ip

> <DedicatedIP> retrieve_dedicated_ip(dedicated_ip_id)

Retrieve dedicated IP set

Retrieve the dedicated IP set with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DedicatedIPsApi.new
dedicated_ip_id = 'dedicated_ip_id_example' # String | The ID of the dedicated IP set

begin
  # Retrieve dedicated IP set
  result = api_instance.retrieve_dedicated_ip(dedicated_ip_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->retrieve_dedicated_ip: #{e}"
end
```

#### Using the retrieve_dedicated_ip_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DedicatedIP>, Integer, Hash)> retrieve_dedicated_ip_with_http_info(dedicated_ip_id)

```ruby
begin
  # Retrieve dedicated IP set
  data, status_code, headers = api_instance.retrieve_dedicated_ip_with_http_info(dedicated_ip_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DedicatedIP>
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->retrieve_dedicated_ip_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dedicated_ip_id** | **String** | The ID of the dedicated IP set |  |

### Return type

[**DedicatedIP**](DedicatedIP.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_dedicated_ip

> <DedicatedIP> update_dedicated_ip(dedicated_ip_id, dedicated_ippatch)

Update dedicated IP set

Update the dedicated IP set with the provided ID. All fields are optional. Omitted fields are left unchanged. To switch from environment-scoped to workspace-scoped, provide `environmentIds: []`. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DedicatedIPsApi.new
dedicated_ip_id = 'dedicated_ip_id_example' # String | The ID of the dedicated IP set
dedicated_ippatch = RenderAPI::DedicatedIPPATCH.new # DedicatedIPPATCH | 

begin
  # Update dedicated IP set
  result = api_instance.update_dedicated_ip(dedicated_ip_id, dedicated_ippatch)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->update_dedicated_ip: #{e}"
end
```

#### Using the update_dedicated_ip_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DedicatedIP>, Integer, Hash)> update_dedicated_ip_with_http_info(dedicated_ip_id, dedicated_ippatch)

```ruby
begin
  # Update dedicated IP set
  data, status_code, headers = api_instance.update_dedicated_ip_with_http_info(dedicated_ip_id, dedicated_ippatch)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DedicatedIP>
rescue RenderAPI::ApiError => e
  puts "Error when calling DedicatedIPsApi->update_dedicated_ip_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dedicated_ip_id** | **String** | The ID of the dedicated IP set |  |
| **dedicated_ippatch** | [**DedicatedIPPATCH**](DedicatedIPPATCH.md) |  |  |

### Return type

[**DedicatedIP**](DedicatedIP.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

