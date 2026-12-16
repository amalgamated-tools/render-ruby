# RenderAPI::WorkspacesApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**list_owners**](WorkspacesApi.md#list_owners) | **GET** /owners | List workspaces |
| [**remove_workspace_member**](WorkspacesApi.md#remove_workspace_member) | **DELETE** /owners/{ownerId}/members/{userId} | Remove workspace member |
| [**retrieve_owner**](WorkspacesApi.md#retrieve_owner) | **GET** /owners/{ownerId} | Retrieve workspace |
| [**retrieve_owner_members**](WorkspacesApi.md#retrieve_owner_members) | **GET** /owners/{ownerId}/members | List workspace members |
| [**update_workspace_member**](WorkspacesApi.md#update_workspace_member) | **PATCH** /owners/{ownerId}/members/{userId} | Update workspace member role |


## list_owners

> <Array<OwnerWithCursor>> list_owners(opts)

List workspaces

List the workspaces that your API key has access to, optionally filtered by name or owner email address. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkspacesApi.new
opts = {
  name: ['inner_example'], # Array<String> | Only return workspaces with one of the provided names. Only exact matches are returned.
  email: ['inner_example'], # Array<String> | Only return workspaces owned by one of the provided email addresses.
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List workspaces
  result = api_instance.list_owners(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->list_owners: #{e}"
end
```

#### Using the list_owners_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<OwnerWithCursor>>, Integer, Hash)> list_owners_with_http_info(opts)

```ruby
begin
  # List workspaces
  data, status_code, headers = api_instance.list_owners_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<OwnerWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->list_owners_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | [**Array&lt;String&gt;**](String.md) | Only return workspaces with one of the provided names. Only exact matches are returned. | [optional] |
| **email** | [**Array&lt;String&gt;**](String.md) | Only return workspaces owned by one of the provided email addresses. | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;OwnerWithCursor&gt;**](OwnerWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## remove_workspace_member

> remove_workspace_member(owner_id, user_id)

Remove workspace member

Remove a user from the specified workspace. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkspacesApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return resources for
user_id = 'usr-5k6m7n8p9q0r1s2t3u4v' # String | The ID of the user (Render object ID with a `usr-` prefix).

begin
  # Remove workspace member
  api_instance.remove_workspace_member(owner_id, user_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->remove_workspace_member: #{e}"
end
```

#### Using the remove_workspace_member_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> remove_workspace_member_with_http_info(owner_id, user_id)

```ruby
begin
  # Remove workspace member
  data, status_code, headers = api_instance.remove_workspace_member_with_http_info(owner_id, user_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->remove_workspace_member_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return resources for |  |
| **user_id** | **String** | The ID of the user (Render object ID with a &#x60;usr-&#x60; prefix). |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_owner

> <Owner> retrieve_owner(owner_id)

Retrieve workspace

Retrieve the workspace with the provided ID.  Workspace IDs start with `tea-`. If you provide a user ID (starts with `own-`), this endpoint returns the user's default workspace. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkspacesApi.new
owner_id = 'owner_id_example' # String | The ID of the user or team

begin
  # Retrieve workspace
  result = api_instance.retrieve_owner(owner_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->retrieve_owner: #{e}"
end
```

#### Using the retrieve_owner_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Owner>, Integer, Hash)> retrieve_owner_with_http_info(owner_id)

```ruby
begin
  # Retrieve workspace
  data, status_code, headers = api_instance.retrieve_owner_with_http_info(owner_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Owner>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->retrieve_owner_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the user or team |  |

### Return type

[**Owner**](Owner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_owner_members

> <Array<TeamMember>> retrieve_owner_members(owner_id)

List workspace members

Retrieves the list of users belonging to the workspace with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkspacesApi.new
owner_id = 'owner_id_example' # String | The ID of the team

begin
  # List workspace members
  result = api_instance.retrieve_owner_members(owner_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->retrieve_owner_members: #{e}"
end
```

#### Using the retrieve_owner_members_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<TeamMember>>, Integer, Hash)> retrieve_owner_members_with_http_info(owner_id)

```ruby
begin
  # List workspace members
  data, status_code, headers = api_instance.retrieve_owner_members_with_http_info(owner_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<TeamMember>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->retrieve_owner_members_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the team |  |

### Return type

[**Array&lt;TeamMember&gt;**](TeamMember.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_workspace_member

> <TeamMember> update_workspace_member(owner_id, user_id, update_workspace_member_request)

Update workspace member role

Update the role of an existing workspace member. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkspacesApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return resources for
user_id = 'usr-5k6m7n8p9q0r1s2t3u4v' # String | The ID of the user (Render object ID with a `usr-` prefix).
update_workspace_member_request = RenderAPI::UpdateWorkspaceMemberRequest.new({role: RenderAPI::TeamMemberRole::ADMIN}) # UpdateWorkspaceMemberRequest | 

begin
  # Update workspace member role
  result = api_instance.update_workspace_member(owner_id, user_id, update_workspace_member_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->update_workspace_member: #{e}"
end
```

#### Using the update_workspace_member_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TeamMember>, Integer, Hash)> update_workspace_member_with_http_info(owner_id, user_id, update_workspace_member_request)

```ruby
begin
  # Update workspace member role
  data, status_code, headers = api_instance.update_workspace_member_with_http_info(owner_id, user_id, update_workspace_member_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TeamMember>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkspacesApi->update_workspace_member_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return resources for |  |
| **user_id** | **String** | The ID of the user (Render object ID with a &#x60;usr-&#x60; prefix). |  |
| **update_workspace_member_request** | [**UpdateWorkspaceMemberRequest**](UpdateWorkspaceMemberRequest.md) |  |  |

### Return type

[**TeamMember**](TeamMember.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

