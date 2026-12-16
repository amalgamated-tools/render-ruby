# RenderAPI::AuditLogsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**list_organization_audit_logs**](AuditLogsApi.md#list_organization_audit_logs) | **GET** /organizations/{orgId}/audit-logs | List organization audit logs |
| [**list_owner_audit_logs**](AuditLogsApi.md#list_owner_audit_logs) | **GET** /owners/{ownerId}/audit-logs | List workspace audit logs |


## list_organization_audit_logs

> <Array<AuditLogWithCursor>> list_organization_audit_logs(org_id, opts)

List organization audit logs

Retrieve audit logs for a specific organization with optional filtering and pagination. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::AuditLogsApi.new
org_id = 'org_id_example' # String | The unique identifier of the organization
opts = {
  start_time: Time.parse('2023-01-01T00:00Z'), # Time | Start time for filtering audit logs (ISO 8601 format)
  end_time: Time.parse('2023-12-31T23:59:59Z'), # Time | End time for filtering audit logs (ISO 8601 format)
  direction: 'forward', # String | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range. 
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of audit log items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List organization audit logs
  result = api_instance.list_organization_audit_logs(org_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling AuditLogsApi->list_organization_audit_logs: #{e}"
end
```

#### Using the list_organization_audit_logs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<AuditLogWithCursor>>, Integer, Hash)> list_organization_audit_logs_with_http_info(org_id, opts)

```ruby
begin
  # List organization audit logs
  data, status_code, headers = api_instance.list_organization_audit_logs_with_http_info(org_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<AuditLogWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling AuditLogsApi->list_organization_audit_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_id** | **String** | The unique identifier of the organization |  |
| **start_time** | **Time** | Start time for filtering audit logs (ISO 8601 format) | [optional] |
| **end_time** | **Time** | End time for filtering audit logs (ISO 8601 format) | [optional] |
| **direction** | **String** | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range.  | [optional][default to &#39;backward&#39;] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of audit log items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;AuditLogWithCursor&gt;**](AuditLogWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_owner_audit_logs

> <Array<AuditLogWithCursor>> list_owner_audit_logs(owner_id, opts)

List workspace audit logs

Retrieve audit logs for a specific workspace with optional filtering and pagination. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::AuditLogsApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace to return resources for
opts = {
  start_time: Time.parse('2023-01-01T00:00Z'), # Time | Start time for filtering audit logs (ISO 8601 format)
  end_time: Time.parse('2023-12-31T23:59:59Z'), # Time | End time for filtering audit logs (ISO 8601 format)
  direction: 'forward', # String | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range. 
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of audit log items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List workspace audit logs
  result = api_instance.list_owner_audit_logs(owner_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling AuditLogsApi->list_owner_audit_logs: #{e}"
end
```

#### Using the list_owner_audit_logs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<AuditLogWithCursor>>, Integer, Hash)> list_owner_audit_logs_with_http_info(owner_id, opts)

```ruby
begin
  # List workspace audit logs
  data, status_code, headers = api_instance.list_owner_audit_logs_with_http_info(owner_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<AuditLogWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling AuditLogsApi->list_owner_audit_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to return resources for |  |
| **start_time** | **Time** | Start time for filtering audit logs (ISO 8601 format) | [optional] |
| **end_time** | **Time** | End time for filtering audit logs (ISO 8601 format) | [optional] |
| **direction** | **String** | The direction to query logs for. Backward will return most recent logs first. Forward will start with the oldest logs in the time range.  | [optional][default to &#39;backward&#39;] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of audit log items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;AuditLogWithCursor&gt;**](AuditLogWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

