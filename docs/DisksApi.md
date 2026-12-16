# RenderAPI::DisksApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_disk**](DisksApi.md#add_disk) | **POST** /disks | Add disk |
| [**delete_disk**](DisksApi.md#delete_disk) | **DELETE** /disks/{diskId} | Delete disk |
| [**list_disks**](DisksApi.md#list_disks) | **GET** /disks | List disks |
| [**list_snapshots**](DisksApi.md#list_snapshots) | **GET** /disks/{diskId}/snapshots | List snapshots |
| [**restore_snapshot**](DisksApi.md#restore_snapshot) | **POST** /disks/{diskId}/snapshots/restore | Restore snapshot |
| [**retrieve_disk**](DisksApi.md#retrieve_disk) | **GET** /disks/{diskId} | Retrieve disk |
| [**update_disk**](DisksApi.md#update_disk) | **PATCH** /disks/{diskId} | Update disk |


## add_disk

> <AddDisk201Response> add_disk(add_disk_request)

Add disk

Attach a persistent disk to a web service, private service, or background worker.  The service must be redeployed for the disk to be attached. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DisksApi.new
add_disk_request = RenderAPI::AddDiskRequest.new({name: 'name_example', size_gb: 37, mount_path: 'mount_path_example', service_id: 'service_id_example'}) # AddDiskRequest | 

begin
  # Add disk
  result = api_instance.add_disk(add_disk_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->add_disk: #{e}"
end
```

#### Using the add_disk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AddDisk201Response>, Integer, Hash)> add_disk_with_http_info(add_disk_request)

```ruby
begin
  # Add disk
  data, status_code, headers = api_instance.add_disk_with_http_info(add_disk_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AddDisk201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->add_disk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **add_disk_request** | [**AddDiskRequest**](AddDiskRequest.md) |  |  |

### Return type

[**AddDisk201Response**](AddDisk201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_disk

> delete_disk(disk_id)

Delete disk

Delete a persistent disk attached to a service.  **All data on the disk will be lost.** The disk's associated service will immediately lose access to it. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DisksApi.new
disk_id = 'dsk-cph1rs3idesc73a2b2mg' # String | The ID of the disk

begin
  # Delete disk
  api_instance.delete_disk(disk_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->delete_disk: #{e}"
end
```

#### Using the delete_disk_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_disk_with_http_info(disk_id)

```ruby
begin
  # Delete disk
  data, status_code, headers = api_instance.delete_disk_with_http_info(disk_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->delete_disk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **disk_id** | **String** | The ID of the disk |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_disks

> <Array<DiskWithCursor>> list_disks(opts)

List disks

List persistent disks matching the provided filters. If no filters are provided, returns all disks you have permissions to view. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DisksApi.new
opts = {
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  disk_id: ['dsk-cph1rs3idesc73a2b2mg'], # Array<String> | Filter by disk IDs
  name: ['inner_example'], # Array<String> | Filter by name
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for resources created after a certain time (specified as an ISO 8601 timestamp)
  updated_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp)
  updated_after: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp)
  service_id: ['inner_example'], # Array<String> | Filter for resources by service ID
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List disks
  result = api_instance.list_disks(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->list_disks: #{e}"
end
```

#### Using the list_disks_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<DiskWithCursor>>, Integer, Hash)> list_disks_with_http_info(opts)

```ruby
begin
  # List disks
  data, status_code, headers = api_instance.list_disks_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<DiskWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->list_disks_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **disk_id** | [**Array&lt;String&gt;**](String.md) | Filter by disk IDs | [optional] |
| **name** | [**Array&lt;String&gt;**](String.md) | Filter by name | [optional] |
| **created_before** | **Time** | Filter for resources created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for resources created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_before** | **Time** | Filter for resources updated before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **updated_after** | **Time** | Filter for resources updated after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **service_id** | [**Array&lt;String&gt;**](String.md) | Filter for resources by service ID | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;DiskWithCursor&gt;**](DiskWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_snapshots

> <Array<DiskSnapshot>> list_snapshots(disk_id)

List snapshots

List snapshots for the persistent disk with the provided ID. Each snapshot is a point-in-time copy of the disk's data. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DisksApi.new
disk_id = 'disk_id_example' # String | The ID of the disk

begin
  # List snapshots
  result = api_instance.list_snapshots(disk_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->list_snapshots: #{e}"
end
```

#### Using the list_snapshots_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<DiskSnapshot>>, Integer, Hash)> list_snapshots_with_http_info(disk_id)

```ruby
begin
  # List snapshots
  data, status_code, headers = api_instance.list_snapshots_with_http_info(disk_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<DiskSnapshot>>
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->list_snapshots_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **disk_id** | **String** | The ID of the disk |  |

### Return type

[**Array&lt;DiskSnapshot&gt;**](DiskSnapshot.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## restore_snapshot

> <AddDisk201Response> restore_snapshot(disk_id, snapshot_restore_post)

Restore snapshot

Restore a persistent disk to an available snapshot.  **This operation is irreversible.** It will overwrite the current disk data. It might also trigger a service deploy.  Snapshot keys returned from the [List snapshots](https://api-docs.render.com/reference/list-snapshots) endpoint expire after 24 hours. If a snapshot key has expired, query the endpoint again for a new key. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DisksApi.new
disk_id = 'disk_id_example' # String | The ID of the disk
snapshot_restore_post = RenderAPI::SnapshotRestorePOST.new({snapshot_key: 'snapshot_key_example'}) # SnapshotRestorePOST | 

begin
  # Restore snapshot
  result = api_instance.restore_snapshot(disk_id, snapshot_restore_post)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->restore_snapshot: #{e}"
end
```

#### Using the restore_snapshot_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AddDisk201Response>, Integer, Hash)> restore_snapshot_with_http_info(disk_id, snapshot_restore_post)

```ruby
begin
  # Restore snapshot
  data, status_code, headers = api_instance.restore_snapshot_with_http_info(disk_id, snapshot_restore_post)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AddDisk201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->restore_snapshot_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **disk_id** | **String** | The ID of the disk |  |
| **snapshot_restore_post** | [**SnapshotRestorePOST**](SnapshotRestorePOST.md) |  |  |

### Return type

[**AddDisk201Response**](AddDisk201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieve_disk

> <AddDisk201Response> retrieve_disk(disk_id)

Retrieve disk

Retrieve the persistent disk with the provided ID. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DisksApi.new
disk_id = 'dsk-cph1rs3idesc73a2b2mg' # String | The ID of the disk

begin
  # Retrieve disk
  result = api_instance.retrieve_disk(disk_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->retrieve_disk: #{e}"
end
```

#### Using the retrieve_disk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AddDisk201Response>, Integer, Hash)> retrieve_disk_with_http_info(disk_id)

```ruby
begin
  # Retrieve disk
  data, status_code, headers = api_instance.retrieve_disk_with_http_info(disk_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AddDisk201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->retrieve_disk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **disk_id** | **String** | The ID of the disk |  |

### Return type

[**AddDisk201Response**](AddDisk201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_disk

> <AddDisk201Response> update_disk(disk_id, update_disk_request)

Update disk

Update the persistent disk with the provided ID.  The disk's associated service must be deployed and active for updates to take effect.  When resizing a disk, the new size must be greater than the current size. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::DisksApi.new
disk_id = 'dsk-cph1rs3idesc73a2b2mg' # String | The ID of the disk
update_disk_request = RenderAPI::UpdateDiskRequest.new # UpdateDiskRequest | 

begin
  # Update disk
  result = api_instance.update_disk(disk_id, update_disk_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->update_disk: #{e}"
end
```

#### Using the update_disk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AddDisk201Response>, Integer, Hash)> update_disk_with_http_info(disk_id, update_disk_request)

```ruby
begin
  # Update disk
  data, status_code, headers = api_instance.update_disk_with_http_info(disk_id, update_disk_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AddDisk201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling DisksApi->update_disk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **disk_id** | **String** | The ID of the disk |  |
| **update_disk_request** | [**UpdateDiskRequest**](UpdateDiskRequest.md) |  |  |

### Return type

[**AddDisk201Response**](AddDisk201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

