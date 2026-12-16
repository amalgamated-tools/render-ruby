# RenderAPI::RegistryCredentialsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_registry_credential**](RegistryCredentialsApi.md#create_registry_credential) | **POST** /registrycredentials | Create registry credential |
| [**delete_registry_credential**](RegistryCredentialsApi.md#delete_registry_credential) | **DELETE** /registrycredentials/{registryCredentialId} | Delete registry credential |
| [**list_registry_credentials**](RegistryCredentialsApi.md#list_registry_credentials) | **GET** /registrycredentials | List registry credentials |
| [**retrieve_registry_credential**](RegistryCredentialsApi.md#retrieve_registry_credential) | **GET** /registrycredentials/{registryCredentialId} | Retrieve registry credential |
| [**update_registry_credential**](RegistryCredentialsApi.md#update_registry_credential) | **PATCH** /registrycredentials/{registryCredentialId} | Update registry credential |


## create_registry_credential

> <RegistryCredential> create_registry_credential(create_registry_credential_request)

Create registry credential

Create a new registry credential.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RegistryCredentialsApi.new
create_registry_credential_request = RenderAPI::CreateRegistryCredentialRequest.new({registry: RenderAPI::RegistryCredentialRegistry::GITHUB, name: 'name_example', username: 'username_example', auth_token: 'auth_token_example', owner_id: 'owner_id_example'}) # CreateRegistryCredentialRequest | 

begin
  # Create registry credential
  result = api_instance.create_registry_credential(create_registry_credential_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->create_registry_credential: #{e}"
end
```

#### Using the create_registry_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RegistryCredential>, Integer, Hash)> create_registry_credential_with_http_info(create_registry_credential_request)

```ruby
begin
  # Create registry credential
  data, status_code, headers = api_instance.create_registry_credential_with_http_info(create_registry_credential_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RegistryCredential>
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->create_registry_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_registry_credential_request** | [**CreateRegistryCredentialRequest**](CreateRegistryCredentialRequest.md) |  |  |

### Return type

[**RegistryCredential**](RegistryCredential.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_registry_credential

> delete_registry_credential(registry_credential_id)

Delete registry credential

Delete the registry credential with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RegistryCredentialsApi.new
registry_credential_id = 'registry_credential_id_example' # String | The ID of the registry credential

begin
  # Delete registry credential
  api_instance.delete_registry_credential(registry_credential_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->delete_registry_credential: #{e}"
end
```

#### Using the delete_registry_credential_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_registry_credential_with_http_info(registry_credential_id)

```ruby
begin
  # Delete registry credential
  data, status_code, headers = api_instance.delete_registry_credential_with_http_info(registry_credential_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->delete_registry_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **registry_credential_id** | **String** | The ID of the registry credential |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_registry_credentials

> <Array<RegistryCredential>> list_registry_credentials(opts)

List registry credentials

List registry credentials matching the provided filters. If no filters are provided, returns all registry credentials you have permissions to view. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RegistryCredentialsApi.new
opts = {
  name: ['inner_example'], # Array<String> | Filter for the name of a credential
  username: ['inner_example'], # Array<String> | Filter for the username of a credential
  type: [RenderAPI::RegistryCredentialRegistry::GITHUB], # Array<RegistryCredentialRegistry> | Filter for the registry type for the credential
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for services created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for services created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for services updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for services updated after a certain time (specified as an ISO 8601 timestamp)
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List registry credentials
  result = api_instance.list_registry_credentials(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->list_registry_credentials: #{e}"
end
```

#### Using the list_registry_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<RegistryCredential>>, Integer, Hash)> list_registry_credentials_with_http_info(opts)

```ruby
begin
  # List registry credentials
  data, status_code, headers = api_instance.list_registry_credentials_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<RegistryCredential>>
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->list_registry_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter for the name of a credential | [optional] |
| **username** | [**Array&lt;String&gt;**](String.md) | Filter for the username of a credential | [optional] |
| **type** | [**Array&lt;RegistryCredentialRegistry&gt;**](RegistryCredentialRegistry.md) | Filter for the registry type for the credential | [optional] |
| **created_before** | **Time** | Filter for services created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for services created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for services updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for services updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;RegistryCredential&gt;**](RegistryCredential.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_registry_credential

> <RegistryCredential> retrieve_registry_credential(registry_credential_id)

Retrieve registry credential

Retrieve the registry credential with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RegistryCredentialsApi.new
registry_credential_id = 'registry_credential_id_example' # String | The ID of the registry credential

begin
  # Retrieve registry credential
  result = api_instance.retrieve_registry_credential(registry_credential_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->retrieve_registry_credential: #{e}"
end
```

#### Using the retrieve_registry_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RegistryCredential>, Integer, Hash)> retrieve_registry_credential_with_http_info(registry_credential_id)

```ruby
begin
  # Retrieve registry credential
  data, status_code, headers = api_instance.retrieve_registry_credential_with_http_info(registry_credential_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RegistryCredential>
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->retrieve_registry_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **registry_credential_id** | **String** | The ID of the registry credential |  |

### Return type

[**RegistryCredential**](RegistryCredential.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_registry_credential

> <RegistryCredential> update_registry_credential(registry_credential_id, update_registry_credential_request)

Update registry credential

Update the registry credential with the provided ID. Services that use this credential must be redeployed to use updated values.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::RegistryCredentialsApi.new
registry_credential_id = 'registry_credential_id_example' # String | The ID of the registry credential
update_registry_credential_request = RenderAPI::UpdateRegistryCredentialRequest.new({registry: RenderAPI::RegistryCredentialRegistry::GITHUB, name: 'name_example', username: 'username_example', auth_token: 'auth_token_example'}) # UpdateRegistryCredentialRequest | 

begin
  # Update registry credential
  result = api_instance.update_registry_credential(registry_credential_id, update_registry_credential_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->update_registry_credential: #{e}"
end
```

#### Using the update_registry_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RegistryCredential>, Integer, Hash)> update_registry_credential_with_http_info(registry_credential_id, update_registry_credential_request)

```ruby
begin
  # Update registry credential
  data, status_code, headers = api_instance.update_registry_credential_with_http_info(registry_credential_id, update_registry_credential_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RegistryCredential>
rescue RenderAPI::ApiError => e
  puts "Error when calling RegistryCredentialsApi->update_registry_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **registry_credential_id** | **String** | The ID of the registry credential |  |
| **update_registry_credential_request** | [**UpdateRegistryCredentialRequest**](UpdateRegistryCredentialRequest.md) |  |  |

### Return type

[**RegistryCredential**](RegistryCredential.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

