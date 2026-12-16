# RenderAPI::WebhooksApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_webhook**](WebhooksApi.md#create_webhook) | **POST** /webhooks | Create a webhook |
| [**delete_webhook**](WebhooksApi.md#delete_webhook) | **DELETE** /webhooks/{webhookId} | Delete a webhook |
| [**list_webhook_events**](WebhooksApi.md#list_webhook_events) | **GET** /webhooks/{webhookId}/events | List webhook events |
| [**list_webhooks**](WebhooksApi.md#list_webhooks) | **GET** /webhooks | List webhooks |
| [**retrieve_webhook**](WebhooksApi.md#retrieve_webhook) | **GET** /webhooks/{webhookId} | Retrieve a webhook |
| [**update_webhook**](WebhooksApi.md#update_webhook) | **PATCH** /webhooks/{webhookId} | Update a webhook |


## create_webhook

> <CreateWebhook201Response> create_webhook(create_webhook_request)

Create a webhook

Create a new webhook. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WebhooksApi.new
create_webhook_request = RenderAPI::CreateWebhookRequest.new({owner_id: 'owner_id_example', url: 'url_example', name: 'name_example', enabled: false, event_filter: ['artifact_fetch_failed']}) # CreateWebhookRequest | 

begin
  # Create a webhook
  result = api_instance.create_webhook(create_webhook_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->create_webhook: #{e}"
end
```

#### Using the create_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWebhook201Response>, Integer, Hash)> create_webhook_with_http_info(create_webhook_request)

```ruby
begin
  # Create a webhook
  data, status_code, headers = api_instance.create_webhook_with_http_info(create_webhook_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWebhook201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->create_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_webhook_request** | [**CreateWebhookRequest**](CreateWebhookRequest.md) |  |  |

### Return type

[**CreateWebhook201Response**](CreateWebhook201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_webhook

> delete_webhook(webhook_id)

Delete a webhook

Delete the webhook with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WebhooksApi.new
webhook_id = 'whk-d04m9b1r0fns73ckp94f' # String | Unique identifier for the webhook

begin
  # Delete a webhook
  api_instance.delete_webhook(webhook_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->delete_webhook: #{e}"
end
```

#### Using the delete_webhook_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_webhook_with_http_info(webhook_id)

```ruby
begin
  # Delete a webhook
  data, status_code, headers = api_instance.delete_webhook_with_http_info(webhook_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->delete_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Unique identifier for the webhook |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_webhook_events

> <Array<WebhookEventWithCursor>> list_webhook_events(webhook_id, opts)

List webhook events

Retrieve a list of events that have been sent to this webhook, with optional filtering by timestamp. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WebhooksApi.new
webhook_id = 'whk-d04m9b1r0fns73ckp94f' # String | Unique identifier for the webhook
opts = {
  sent_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter events sent before this time (specified as an ISO 8601 timestamp)
  sent_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for resources sent after a certain time (specified as an ISO 8601 timestamp)
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  cursor: 'cursor_example' # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List webhook events
  result = api_instance.list_webhook_events(webhook_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->list_webhook_events: #{e}"
end
```

#### Using the list_webhook_events_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<WebhookEventWithCursor>>, Integer, Hash)> list_webhook_events_with_http_info(webhook_id, opts)

```ruby
begin
  # List webhook events
  data, status_code, headers = api_instance.list_webhook_events_with_http_info(webhook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<WebhookEventWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->list_webhook_events_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Unique identifier for the webhook |  |
| **sent_before** | **Time** | Filter events sent before this time (specified as an ISO 8601 timestamp) | [optional] |
| **sent_after** | **Time** | Filter for resources sent after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |

### Return type

[**Array&lt;WebhookEventWithCursor&gt;**](WebhookEventWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_webhooks

> <Array<WebhookWithCursor>> list_webhooks(opts)

List webhooks

List webhooks

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WebhooksApi.new
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  owner_id: ['inner_example'] # Array<String> | The ID of the workspaces to return resources for
}

begin
  # List webhooks
  result = api_instance.list_webhooks(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->list_webhooks: #{e}"
end
```

#### Using the list_webhooks_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<WebhookWithCursor>>, Integer, Hash)> list_webhooks_with_http_info(opts)

```ruby
begin
  # List webhooks
  data, status_code, headers = api_instance.list_webhooks_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<WebhookWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->list_webhooks_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |

### Return type

[**Array&lt;WebhookWithCursor&gt;**](WebhookWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_webhook

> <CreateWebhook201Response> retrieve_webhook(webhook_id)

Retrieve a webhook

Retrieve the webhook with the provided ID

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WebhooksApi.new
webhook_id = 'whk-d04m9b1r0fns73ckp94f' # String | Unique identifier for the webhook

begin
  # Retrieve a webhook
  result = api_instance.retrieve_webhook(webhook_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->retrieve_webhook: #{e}"
end
```

#### Using the retrieve_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWebhook201Response>, Integer, Hash)> retrieve_webhook_with_http_info(webhook_id)

```ruby
begin
  # Retrieve a webhook
  data, status_code, headers = api_instance.retrieve_webhook_with_http_info(webhook_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWebhook201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->retrieve_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Unique identifier for the webhook |  |

### Return type

[**CreateWebhook201Response**](CreateWebhook201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_webhook

> <CreateWebhook201Response> update_webhook(webhook_id, update_webhook_request)

Update a webhook

Update the webhook with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WebhooksApi.new
webhook_id = 'whk-d04m9b1r0fns73ckp94f' # String | Unique identifier for the webhook
update_webhook_request = RenderAPI::UpdateWebhookRequest.new # UpdateWebhookRequest | 

begin
  # Update a webhook
  result = api_instance.update_webhook(webhook_id, update_webhook_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->update_webhook: #{e}"
end
```

#### Using the update_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWebhook201Response>, Integer, Hash)> update_webhook_with_http_info(webhook_id, update_webhook_request)

```ruby
begin
  # Update a webhook
  data, status_code, headers = api_instance.update_webhook_with_http_info(webhook_id, update_webhook_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWebhook201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WebhooksApi->update_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Unique identifier for the webhook |  |
| **update_webhook_request** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md) |  |  |

### Return type

[**CreateWebhook201Response**](CreateWebhook201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

