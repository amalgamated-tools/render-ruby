# RenderAPI::NotificationSettingsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**list_notification_overrides**](NotificationSettingsApi.md#list_notification_overrides) | **GET** /notification-settings/overrides | List notification overrides |
| [**patch_owner_notification_settings**](NotificationSettingsApi.md#patch_owner_notification_settings) | **PATCH** /notification-settings/owners/{ownerId} | Update notification settings |
| [**patch_service_notification_overrides**](NotificationSettingsApi.md#patch_service_notification_overrides) | **PATCH** /notification-settings/overrides/services/{serviceId} | Update notification override |
| [**retrieve_owner_notification_settings**](NotificationSettingsApi.md#retrieve_owner_notification_settings) | **GET** /notification-settings/owners/{ownerId} | Retrieve notification settings |
| [**retrieve_service_notification_overrides**](NotificationSettingsApi.md#retrieve_service_notification_overrides) | **GET** /notification-settings/overrides/services/{serviceId} | Retrieve notification override |


## list_notification_overrides

> <Array<NotificationOverrideWithCursor>> list_notification_overrides(opts)

List notification overrides

List notification overrides matching the provided filters. If no filters are provided, returns all notification overrides for all workspaces the user belongs to. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::NotificationSettingsApi.new
opts = {
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  service_id: ['inner_example'], # Array<String> | Filter for resources by service ID
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List notification overrides
  result = api_instance.list_notification_overrides(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->list_notification_overrides: #{e}"
end
```

#### Using the list_notification_overrides_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<NotificationOverrideWithCursor>>, Integer, Hash)> list_notification_overrides_with_http_info(opts)

```ruby
begin
  # List notification overrides
  data, status_code, headers = api_instance.list_notification_overrides_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<NotificationOverrideWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->list_notification_overrides_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **service_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources by service ID | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;NotificationOverrideWithCursor&gt;**](NotificationOverrideWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## patch_owner_notification_settings

> <RetrieveOwnerNotificationSettings200Response> patch_owner_notification_settings(owner_id, patch_owner_notification_settings_request)

Update notification settings

Update notification settings for the owner with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::NotificationSettingsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return resources for
patch_owner_notification_settings_request = RenderAPI::PatchOwnerNotificationSettingsRequest.new # PatchOwnerNotificationSettingsRequest | 

begin
  # Update notification settings
  result = api_instance.patch_owner_notification_settings(owner_id, patch_owner_notification_settings_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->patch_owner_notification_settings: #{e}"
end
```

#### Using the patch_owner_notification_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveOwnerNotificationSettings200Response>, Integer, Hash)> patch_owner_notification_settings_with_http_info(owner_id, patch_owner_notification_settings_request)

```ruby
begin
  # Update notification settings
  data, status_code, headers = api_instance.patch_owner_notification_settings_with_http_info(owner_id, patch_owner_notification_settings_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveOwnerNotificationSettings200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->patch_owner_notification_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return resources for |  |
| **patch_owner_notification_settings_request** | [**PatchOwnerNotificationSettingsRequest**](PatchOwnerNotificationSettingsRequest.md) |  |  |

### Return type

[**RetrieveOwnerNotificationSettings200Response**](RetrieveOwnerNotificationSettings200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## patch_service_notification_overrides

> <RetrieveServiceNotificationOverrides200Response> patch_service_notification_overrides(service_id, patch_service_notification_overrides_request)

Update notification override

Update the notification override for the service with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::NotificationSettingsApi.new
service_id = 'service_id_example' # String | The ID of the service
patch_service_notification_overrides_request = RenderAPI::PatchServiceNotificationOverridesRequest.new # PatchServiceNotificationOverridesRequest | 

begin
  # Update notification override
  result = api_instance.patch_service_notification_overrides(service_id, patch_service_notification_overrides_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->patch_service_notification_overrides: #{e}"
end
```

#### Using the patch_service_notification_overrides_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveServiceNotificationOverrides200Response>, Integer, Hash)> patch_service_notification_overrides_with_http_info(service_id, patch_service_notification_overrides_request)

```ruby
begin
  # Update notification override
  data, status_code, headers = api_instance.patch_service_notification_overrides_with_http_info(service_id, patch_service_notification_overrides_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveServiceNotificationOverrides200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->patch_service_notification_overrides_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **patch_service_notification_overrides_request** | [**PatchServiceNotificationOverridesRequest**](PatchServiceNotificationOverridesRequest.md) |  |  |

### Return type

[**RetrieveServiceNotificationOverrides200Response**](RetrieveServiceNotificationOverrides200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieve_owner_notification_settings

> <RetrieveOwnerNotificationSettings200Response> retrieve_owner_notification_settings(owner_id)

Retrieve notification settings

Retrieve notification settings for the owner with the provided ID.  Note that you provide an owner ID to this endpoint, not the ID for a particular resource. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::NotificationSettingsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return resources for

begin
  # Retrieve notification settings
  result = api_instance.retrieve_owner_notification_settings(owner_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->retrieve_owner_notification_settings: #{e}"
end
```

#### Using the retrieve_owner_notification_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveOwnerNotificationSettings200Response>, Integer, Hash)> retrieve_owner_notification_settings_with_http_info(owner_id)

```ruby
begin
  # Retrieve notification settings
  data, status_code, headers = api_instance.retrieve_owner_notification_settings_with_http_info(owner_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveOwnerNotificationSettings200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->retrieve_owner_notification_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return resources for |  |

### Return type

[**RetrieveOwnerNotificationSettings200Response**](RetrieveOwnerNotificationSettings200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_service_notification_overrides

> <RetrieveServiceNotificationOverrides200Response> retrieve_service_notification_overrides(service_id)

Retrieve notification override

Retrieve the notification override for the service with the provided ID.  Note that you provide a service ID to this endpoint, not the ID for a particular override. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::NotificationSettingsApi.new
service_id = 'service_id_example' # String | The ID of the service

begin
  # Retrieve notification override
  result = api_instance.retrieve_service_notification_overrides(service_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->retrieve_service_notification_overrides: #{e}"
end
```

#### Using the retrieve_service_notification_overrides_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveServiceNotificationOverrides200Response>, Integer, Hash)> retrieve_service_notification_overrides_with_http_info(service_id)

```ruby
begin
  # Retrieve notification override
  data, status_code, headers = api_instance.retrieve_service_notification_overrides_with_http_info(service_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveServiceNotificationOverrides200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling NotificationSettingsApi->retrieve_service_notification_overrides_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |

### Return type

[**RetrieveServiceNotificationOverrides200Response**](RetrieveServiceNotificationOverrides200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

