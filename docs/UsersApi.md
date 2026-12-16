# RenderAPI::UsersApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_user**](UsersApi.md#get_user) | **GET** /users | Get the authenticated user |


## get_user

> <User> get_user

Get the authenticated user

Retrieve the user associated with the provided API key. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::UsersApi.new

begin
  # Get the authenticated user
  result = api_instance.get_user
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling UsersApi->get_user: #{e}"
end
```

#### Using the get_user_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<User>, Integer, Hash)> get_user_with_http_info

```ruby
begin
  # Get the authenticated user
  data, status_code, headers = api_instance.get_user_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <User>
rescue RenderAPI::ApiError => e
  puts "Error when calling UsersApi->get_user_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**User**](User.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

