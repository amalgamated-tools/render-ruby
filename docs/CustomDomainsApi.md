# RenderAPI::CustomDomainsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_custom_domain**](CustomDomainsApi.md#create_custom_domain) | **POST** /services/{serviceId}/custom-domains | Add custom domain |
| [**delete_custom_domain**](CustomDomainsApi.md#delete_custom_domain) | **DELETE** /services/{serviceId}/custom-domains/{customDomainNameOrID} | Delete custom domain |
| [**list_custom_domains**](CustomDomainsApi.md#list_custom_domains) | **GET** /services/{serviceId}/custom-domains | List custom domains |
| [**refresh_custom_domain**](CustomDomainsApi.md#refresh_custom_domain) | **POST** /services/{serviceId}/custom-domains/{customDomainNameOrID}/verify | Verify DNS configuration |
| [**retrieve_custom_domain**](CustomDomainsApi.md#retrieve_custom_domain) | **GET** /services/{serviceId}/custom-domains/{customDomainNameOrID} | Retrieve custom domain |


## create_custom_domain

> <Array<CustomDomain>> create_custom_domain(service_id, create_custom_domain_request)

Add custom domain

Add a custom domain to the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::CustomDomainsApi.new
service_id = 'service_id_example' # String | The ID of the service
create_custom_domain_request = RenderAPI::CreateCustomDomainRequest.new({name: 'name_example'}) # CreateCustomDomainRequest | 

begin
  # Add custom domain
  result = api_instance.create_custom_domain(service_id, create_custom_domain_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->create_custom_domain: #{e}"
end
```

#### Using the create_custom_domain_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<CustomDomain>>, Integer, Hash)> create_custom_domain_with_http_info(service_id, create_custom_domain_request)

```ruby
begin
  # Add custom domain
  data, status_code, headers = api_instance.create_custom_domain_with_http_info(service_id, create_custom_domain_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<CustomDomain>>
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->create_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **create_custom_domain_request** | [**CreateCustomDomainRequest**](CreateCustomDomainRequest.md) |  |  |

### Return type

[**Array&lt;CustomDomain&gt;**](CustomDomain.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_custom_domain

> delete_custom_domain(service_id, custom_domain_name_or_id)

Delete custom domain

Delete a custom domain for a service given the service id and custom domain id or name. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::CustomDomainsApi.new
service_id = 'service_id_example' # String | The ID of the service
custom_domain_name_or_id = 'custom_domain_name_or_id_example' # String | The ID or name of the custom domain

begin
  # Delete custom domain
  api_instance.delete_custom_domain(service_id, custom_domain_name_or_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->delete_custom_domain: #{e}"
end
```

#### Using the delete_custom_domain_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_custom_domain_with_http_info(service_id, custom_domain_name_or_id)

```ruby
begin
  # Delete custom domain
  data, status_code, headers = api_instance.delete_custom_domain_with_http_info(service_id, custom_domain_name_or_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->delete_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **custom_domain_name_or_id** | **String** | The ID or name of the custom domain |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_custom_domains

> <Array<CustomDomainWithCursor>> list_custom_domains(service_id, opts)

List custom domains

List a particular service's custom domains that match the provided filters. If no filters are provided, all custom domains for the service are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::CustomDomainsApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  name: ['inner_example'], # Array<String> | Filter for the names of custom domain
  domain_type: 'apex', # String | Filter for domain type
  verification_status: 'verified', # String | Filter for domain verification status (`verified` or `unverified`)
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for custom domains created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z') # Time | Filter for custom domains created after a certain time (specified as an ISO 8601 timestamp)
}

begin
  # List custom domains
  result = api_instance.list_custom_domains(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->list_custom_domains: #{e}"
end
```

#### Using the list_custom_domains_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<CustomDomainWithCursor>>, Integer, Hash)> list_custom_domains_with_http_info(service_id, opts)

```ruby
begin
  # List custom domains
  data, status_code, headers = api_instance.list_custom_domains_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<CustomDomainWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->list_custom_domains_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter for the names of custom domain | [optional] |
| **domain_type** | **String** | Filter for domain type | [optional] |
| **verification_status** | **String** | Filter for domain verification status (&#x60;verified&#x60; or &#x60;unverified&#x60;) | [optional] |
| **created_before** | **Time** | Filter for custom domains created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for custom domains created after a certain time (specified as an ISO 8601 timestamp) | [optional] |

### Return type

[**Array&lt;CustomDomainWithCursor&gt;**](CustomDomainWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## refresh_custom_domain

> refresh_custom_domain(service_id, custom_domain_name_or_id)

Verify DNS configuration

Verify the DNS configuration for a custom domain. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::CustomDomainsApi.new
service_id = 'service_id_example' # String | The ID of the service
custom_domain_name_or_id = 'custom_domain_name_or_id_example' # String | The ID or name of the custom domain

begin
  # Verify DNS configuration
  api_instance.refresh_custom_domain(service_id, custom_domain_name_or_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->refresh_custom_domain: #{e}"
end
```

#### Using the refresh_custom_domain_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> refresh_custom_domain_with_http_info(service_id, custom_domain_name_or_id)

```ruby
begin
  # Verify DNS configuration
  data, status_code, headers = api_instance.refresh_custom_domain_with_http_info(service_id, custom_domain_name_or_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->refresh_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **custom_domain_name_or_id** | **String** | The ID or name of the custom domain |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_custom_domain

> <CustomDomain> retrieve_custom_domain(service_id, custom_domain_name_or_id)

Retrieve custom domain

Retrieve a particular custom domain for a particular service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::CustomDomainsApi.new
service_id = 'service_id_example' # String | The ID of the service
custom_domain_name_or_id = 'custom_domain_name_or_id_example' # String | The ID or name of the custom domain

begin
  # Retrieve custom domain
  result = api_instance.retrieve_custom_domain(service_id, custom_domain_name_or_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->retrieve_custom_domain: #{e}"
end
```

#### Using the retrieve_custom_domain_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CustomDomain>, Integer, Hash)> retrieve_custom_domain_with_http_info(service_id, custom_domain_name_or_id)

```ruby
begin
  # Retrieve custom domain
  data, status_code, headers = api_instance.retrieve_custom_domain_with_http_info(service_id, custom_domain_name_or_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CustomDomain>
rescue RenderAPI::ApiError => e
  puts "Error when calling CustomDomainsApi->retrieve_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **custom_domain_name_or_id** | **String** | The ID or name of the custom domain |  |

### Return type

[**CustomDomain**](CustomDomain.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

