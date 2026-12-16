# RenderAPI::EventsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**retrieve_event**](EventsApi.md#retrieve_event) | **GET** /events/{eventId} | Retrieve event |


## retrieve_event

> <RetrieveEvent200Response> retrieve_event(event_id)

Retrieve event

Retrieve the details of a particular event 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::EventsApi.new
event_id = 'evt-cph1rs3idesc73a2b2mg' # String | The ID of the event

begin
  # Retrieve event
  result = api_instance.retrieve_event(event_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling EventsApi->retrieve_event: #{e}"
end
```

#### Using the retrieve_event_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveEvent200Response>, Integer, Hash)> retrieve_event_with_http_info(event_id)

```ruby
begin
  # Retrieve event
  data, status_code, headers = api_instance.retrieve_event_with_http_info(event_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveEvent200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling EventsApi->retrieve_event_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_id** | **String** | The ID of the event |  |

### Return type

[**RetrieveEvent200Response**](RetrieveEvent200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

