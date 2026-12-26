# RenderAPI::SandboxesApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**connect_sandbox_files**](SandboxesApi.md#connect_sandbox_files) | **POST** /sandboxes/{sandboxId}/files/{operation}/token | Mint a connect token for a sandbox file transfer |
| [**connect_sandbox_run**](SandboxesApi.md#connect_sandbox_run) | **POST** /sandboxes/{sandboxId}/runs/{operation}/token | Create a connect token for a sandbox run |
| [**create_sandbox**](SandboxesApi.md#create_sandbox) | **POST** /sandboxes | Create sandbox |
| [**create_sandbox_build**](SandboxesApi.md#create_sandbox_build) | **POST** /sandbox-groups/{sandboxGroupId}/builds | Create sandbox build |
| [**create_sandbox_group**](SandboxesApi.md#create_sandbox_group) | **POST** /sandbox-groups | Create sandbox group |
| [**create_sandbox_group_credential**](SandboxesApi.md#create_sandbox_group_credential) | **POST** /sandbox-groups/{sandboxGroupId}/credentials | Create sandbox group credential |
| [**create_sandbox_snapshot**](SandboxesApi.md#create_sandbox_snapshot) | **POST** /sandboxes/{sandboxId}/snapshots | Create sandbox snapshot |
| [**delete_sandbox_build**](SandboxesApi.md#delete_sandbox_build) | **DELETE** /sandbox-groups/{sandboxGroupId}/builds/{buildId} | Delete sandbox build |
| [**delete_sandbox_group_credential**](SandboxesApi.md#delete_sandbox_group_credential) | **DELETE** /sandbox-groups/{sandboxGroupId}/credentials/{credentialId} | Delete sandbox group credential |
| [**delete_sandbox_snapshot**](SandboxesApi.md#delete_sandbox_snapshot) | **DELETE** /sandbox-groups/{sandboxGroupId}/snapshots/{snapshotId} | Delete sandbox snapshot |
| [**expose_sandbox_port**](SandboxesApi.md#expose_sandbox_port) | **PUT** /sandboxes/{sandboxId}/ports/{port} | Expose a sandbox port |
| [**hide_sandbox_port**](SandboxesApi.md#hide_sandbox_port) | **DELETE** /sandboxes/{sandboxId}/ports/{port} | Hide a sandbox port |
| [**list_sandbox_builds**](SandboxesApi.md#list_sandbox_builds) | **GET** /sandbox-groups/{sandboxGroupId}/builds | List sandbox builds |
| [**list_sandbox_executions**](SandboxesApi.md#list_sandbox_executions) | **GET** /sandboxes/{sandboxId}/execs | List executions |
| [**list_sandbox_group_credential_versions**](SandboxesApi.md#list_sandbox_group_credential_versions) | **GET** /sandbox-groups/{sandboxGroupId}/credentials/{credentialId}/versions | List sandbox credential versions |
| [**list_sandbox_group_credentials**](SandboxesApi.md#list_sandbox_group_credentials) | **GET** /sandbox-groups/{sandboxGroupId}/credentials | List sandbox group credentials |
| [**list_sandbox_groups**](SandboxesApi.md#list_sandbox_groups) | **GET** /sandbox-groups | List sandbox groups |
| [**list_sandbox_ports**](SandboxesApi.md#list_sandbox_ports) | **GET** /sandboxes/{sandboxId}/ports | List exposed sandbox ports |
| [**list_sandbox_snapshots**](SandboxesApi.md#list_sandbox_snapshots) | **GET** /sandbox-groups/{sandboxGroupId}/snapshots | List sandbox snapshots |
| [**list_sandboxes**](SandboxesApi.md#list_sandboxes) | **GET** /sandboxes | List sandboxes |
| [**restore_sandbox_group_credential**](SandboxesApi.md#restore_sandbox_group_credential) | **POST** /sandbox-groups/{sandboxGroupId}/credentials/{credentialId}/restore | Restore sandbox credential configuration |
| [**retrieve_sandbox**](SandboxesApi.md#retrieve_sandbox) | **GET** /sandboxes/{sandboxId} | Retrieve sandbox |
| [**retrieve_sandbox_build**](SandboxesApi.md#retrieve_sandbox_build) | **GET** /sandbox-groups/{sandboxGroupId}/builds/{buildId} | Retrieve sandbox build |
| [**retrieve_sandbox_execution**](SandboxesApi.md#retrieve_sandbox_execution) | **GET** /sandboxes/{sandboxId}/execs/{execId} | Retrieve execution |
| [**retrieve_sandbox_group**](SandboxesApi.md#retrieve_sandbox_group) | **GET** /sandbox-groups/{sandboxGroupId} | Retrieve sandbox group |
| [**retrieve_sandbox_group_credential**](SandboxesApi.md#retrieve_sandbox_group_credential) | **GET** /sandbox-groups/{sandboxGroupId}/credentials/{credentialId} | Retrieve sandbox group credential |
| [**retrieve_sandbox_port**](SandboxesApi.md#retrieve_sandbox_port) | **GET** /sandboxes/{sandboxId}/ports/{port} | Retrieve an exposed sandbox port |
| [**retrieve_sandbox_snapshot**](SandboxesApi.md#retrieve_sandbox_snapshot) | **GET** /sandbox-groups/{sandboxGroupId}/snapshots/{snapshotId} | Retrieve sandbox snapshot |
| [**stop_sandbox_execution**](SandboxesApi.md#stop_sandbox_execution) | **POST** /sandboxes/{sandboxId}/execs/{execId}/stop | Stop execution |
| [**suspend_sandbox**](SandboxesApi.md#suspend_sandbox) | **POST** /sandboxes/{sandboxId}/suspend | Suspend sandbox |
| [**terminate_sandbox**](SandboxesApi.md#terminate_sandbox) | **POST** /sandboxes/{sandboxId}/terminate | Terminate sandbox |
| [**update_sandbox_group**](SandboxesApi.md#update_sandbox_group) | **PATCH** /sandbox-groups/{sandboxGroupId} | Update sandbox group |
| [**update_sandbox_group_credential**](SandboxesApi.md#update_sandbox_group_credential) | **PATCH** /sandbox-groups/{sandboxGroupId}/credentials/{credentialId} | Update sandbox group credential |


## connect_sandbox_files

> <ConnectSandboxRun201Response> connect_sandbox_files(sandbox_id, operation, path, opts)

Mint a connect token for a sandbox file transfer

Create a short-lived connect token for a file upload or download. Transfer the file directly to or from the URL in the response, using the token as the bearer token. The token authorizes only the specified sandbox, operation, and path. Its expiration time is returned in `expiresAt`.  Use `application/octet-stream` for a single file or `application/x-tar` for a directory archive. For gzip compression, also set `Content-Encoding: gzip`. Directory downloads return `application/x-tar` with `Content-Encoding: gzip`. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
operation = 'upload' # String | The file transfer operation to authorize. Use `upload` to send a file or tar archive with HTTP PUT, or `download` to retrieve a file or directory archive with HTTP GET.
path = 'path_example' # String | The file or directory path the token authorizes. For archive uploads, this is the directory to extract into. For downloads, it is the file or directory to retrieve.  Relative paths are resolved from the image's `WORKDIR`, or the home directory if no `WORKDIR` is set. Use `.` for that working directory. Absolute paths are resolved from the sandbox filesystem root. 
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Mint a connect token for a sandbox file transfer
  result = api_instance.connect_sandbox_files(sandbox_id, operation, path, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->connect_sandbox_files: #{e}"
end
```

#### Using the connect_sandbox_files_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectSandboxRun201Response>, Integer, Hash)> connect_sandbox_files_with_http_info(sandbox_id, operation, path, opts)

```ruby
begin
  # Mint a connect token for a sandbox file transfer
  data, status_code, headers = api_instance.connect_sandbox_files_with_http_info(sandbox_id, operation, path, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectSandboxRun201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->connect_sandbox_files_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **operation** | **String** | The file transfer operation to authorize. Use &#x60;upload&#x60; to send a file or tar archive with HTTP PUT, or &#x60;download&#x60; to retrieve a file or directory archive with HTTP GET. |  |
| **path** | **String** | The file or directory path the token authorizes. For archive uploads, this is the directory to extract into. For downloads, it is the file or directory to retrieve.  Relative paths are resolved from the image&#39;s &#x60;WORKDIR&#x60;, or the home directory if no &#x60;WORKDIR&#x60; is set. Use &#x60;.&#x60; for that working directory. Absolute paths are resolved from the sandbox filesystem root.  |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

[**ConnectSandboxRun201Response**](ConnectSandboxRun201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## connect_sandbox_run

> <ConnectSandboxRun201Response> connect_sandbox_run(sandbox_id, operation, opts)

Create a connect token for a sandbox run

Create a short-lived connect token for a command run in this sandbox. Send the command to the URL in the response, using the token as the bearer token. The token authorizes only the requested operation. A `session` opens a WebSocket at `uri`, using the `wss` scheme, with the `render.sandbox-exec.v1` subprotocol. While the connection is open, the caller can write to the command's stdin, close stdin, and send it signals. If the connection closes, the command keeps running, as other runs do: its later output is dropped and its stdin closes immediately. Send it a signal before closing, or stop the execution, to end it. A sandbox that started before sessions were available answers the upgrade with 501; recreate it to use sessions. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
operation = 'sync' # String | The command run operation to authorize. Use `sync` for a buffered response, `stream` for server-sent events, or `session` for a WebSocket that also carries the command's stdin. 
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Create a connect token for a sandbox run
  result = api_instance.connect_sandbox_run(sandbox_id, operation, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->connect_sandbox_run: #{e}"
end
```

#### Using the connect_sandbox_run_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectSandboxRun201Response>, Integer, Hash)> connect_sandbox_run_with_http_info(sandbox_id, operation, opts)

```ruby
begin
  # Create a connect token for a sandbox run
  data, status_code, headers = api_instance.connect_sandbox_run_with_http_info(sandbox_id, operation, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectSandboxRun201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->connect_sandbox_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **operation** | **String** | The command run operation to authorize. Use &#x60;sync&#x60; for a buffered response, &#x60;stream&#x60; for server-sent events, or &#x60;session&#x60; for a WebSocket that also carries the command&#39;s stdin.  |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

[**ConnectSandboxRun201Response**](ConnectSandboxRun201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_sandbox

> <CreateSandbox201Response> create_sandbox(create_sandbox_request)

Create sandbox

Create a sandbox and return its initial state. The sandbox might still be starting when the response is returned. To use a saved snapshot or custom image, provide `snapshotId`, `snapshotName`, `buildId`, or `buildName`. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
create_sandbox_request = RenderAPI::CreateSandboxRequest.new({owner_id: 'owner_id_example'}) # CreateSandboxRequest | 

begin
  # Create sandbox
  result = api_instance.create_sandbox(create_sandbox_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox: #{e}"
end
```

#### Using the create_sandbox_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandbox201Response>, Integer, Hash)> create_sandbox_with_http_info(create_sandbox_request)

```ruby
begin
  # Create sandbox
  data, status_code, headers = api_instance.create_sandbox_with_http_info(create_sandbox_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandbox201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_sandbox_request** | [**CreateSandboxRequest**](CreateSandboxRequest.md) |  |  |

### Return type

[**CreateSandbox201Response**](CreateSandbox201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_sandbox_build

> <CreateSandboxBuild201Response> create_sandbox_build(sandbox_group_id, create_sandbox_build_request)

Create sandbox build

Start converting an OCI container image into an image that sandboxes can use. New builds run asynchronously. Retrieve the build until its status is `succeeded` or `failed`. After it succeeds, provide its ID as `buildId` when creating a sandbox.  Render preserves the source image's package repository configuration. If sandboxes created from a custom Debian or Ubuntu image will run `apt-get` under an `allow-list` network policy (which permits only HTTPS egress), configure `https://` apt sources in the source image.  If the group already has a pending, running, or succeeded build for the same name and image digest, Render returns that build. Retrying a failed build starts a new build. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
create_sandbox_build_request = RenderAPI::CreateSandboxBuildRequest.new({name: 'name_example', source_image: 'python:3.13'}) # CreateSandboxBuildRequest | 

begin
  # Create sandbox build
  result = api_instance.create_sandbox_build(sandbox_group_id, create_sandbox_build_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_build: #{e}"
end
```

#### Using the create_sandbox_build_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandboxBuild201Response>, Integer, Hash)> create_sandbox_build_with_http_info(sandbox_group_id, create_sandbox_build_request)

```ruby
begin
  # Create sandbox build
  data, status_code, headers = api_instance.create_sandbox_build_with_http_info(sandbox_group_id, create_sandbox_build_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandboxBuild201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_build_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **create_sandbox_build_request** | [**CreateSandboxBuildRequest**](CreateSandboxBuildRequest.md) |  |  |

### Return type

[**CreateSandboxBuild201Response**](CreateSandboxBuild201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_sandbox_group

> <CreateSandboxGroup201Response> create_sandbox_group(create_sandbox_group_request)

Create sandbox group

Create a sandbox group. The first group created outside an environment becomes the workspace's default.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
create_sandbox_group_request = RenderAPI::CreateSandboxGroupRequest.new({owner_id: 'tea-cph1rs3idesc73a2b2mg', name: 'CI agents'}) # CreateSandboxGroupRequest | 

begin
  # Create sandbox group
  result = api_instance.create_sandbox_group(create_sandbox_group_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_group: #{e}"
end
```

#### Using the create_sandbox_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandboxGroup201Response>, Integer, Hash)> create_sandbox_group_with_http_info(create_sandbox_group_request)

```ruby
begin
  # Create sandbox group
  data, status_code, headers = api_instance.create_sandbox_group_with_http_info(create_sandbox_group_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandboxGroup201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_sandbox_group_request** | [**CreateSandboxGroupRequest**](CreateSandboxGroupRequest.md) |  |  |

### Return type

[**CreateSandboxGroup201Response**](CreateSandboxGroup201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_sandbox_group_credential

> <ListSandboxGroupCredentials200ResponseInner> create_sandbox_group_credential(sandbox_group_id, create_sandbox_group_credential_request)

Create sandbox group credential

Configure a credential for injection into matching outbound HTTPS requests from sandboxes in this group. You assign the credential ID.  Each group supports up to 25 credentials. Current credential settings and secret values have a combined serialized size limit of 200 KiB (204800 bytes). Render retains the current configuration and three distinct prior configurations per credential, with a total storage limit of 1 MiB including version metadata.  The response confirms the configuration was saved. It does not confirm that credential injection is active for a particular sandbox. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
create_sandbox_group_credential_request = RenderAPI::CreateSandboxGroupCredentialRequest.new({id: 'my-inference-key', domain: 'domain_example', value: 'value_example', injection: RenderAPI::ListSandboxGroupCredentials200ResponseInnerInjection.new({type: 'header'})}) # CreateSandboxGroupCredentialRequest | 

begin
  # Create sandbox group credential
  result = api_instance.create_sandbox_group_credential(sandbox_group_id, create_sandbox_group_credential_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_group_credential: #{e}"
end
```

#### Using the create_sandbox_group_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSandboxGroupCredentials200ResponseInner>, Integer, Hash)> create_sandbox_group_credential_with_http_info(sandbox_group_id, create_sandbox_group_credential_request)

```ruby
begin
  # Create sandbox group credential
  data, status_code, headers = api_instance.create_sandbox_group_credential_with_http_info(sandbox_group_id, create_sandbox_group_credential_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSandboxGroupCredentials200ResponseInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_group_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **create_sandbox_group_credential_request** | [**CreateSandboxGroupCredentialRequest**](CreateSandboxGroupCredentialRequest.md) |  |  |

### Return type

[**ListSandboxGroupCredentials200ResponseInner**](ListSandboxGroupCredentials200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_sandbox_snapshot

> <CreateSandboxSnapshot202Response> create_sandbox_snapshot(sandbox_id, opts)

Create sandbox snapshot

Capture a snapshot of a running sandbox. Returns HTTP 202 with the snapshot in `creating` status. Retrieve the snapshot until its status is `available` or `failed`. The sandbox continues running, with a brief pause when capturing a runtime snapshot. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
opts = {
  owner_id: 'owner_id_example', # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
  create_sandbox_snapshot_request: RenderAPI::CreateSandboxSnapshotRequest.new # CreateSandboxSnapshotRequest | 
}

begin
  # Create sandbox snapshot
  result = api_instance.create_sandbox_snapshot(sandbox_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_snapshot: #{e}"
end
```

#### Using the create_sandbox_snapshot_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandboxSnapshot202Response>, Integer, Hash)> create_sandbox_snapshot_with_http_info(sandbox_id, opts)

```ruby
begin
  # Create sandbox snapshot
  data, status_code, headers = api_instance.create_sandbox_snapshot_with_http_info(sandbox_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandboxSnapshot202Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->create_sandbox_snapshot_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |
| **create_sandbox_snapshot_request** | [**CreateSandboxSnapshotRequest**](CreateSandboxSnapshotRequest.md) |  | [optional] |

### Return type

[**CreateSandboxSnapshot202Response**](CreateSandboxSnapshot202Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_sandbox_build

> delete_sandbox_build(sandbox_group_id, build_id)

Delete sandbox build

Delete a build of a sandbox image. The build no longer appears in lists and cannot be retrieved or used to create sandboxes, including by image name. Repeated requests to delete the build return HTTP 204. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
build_id = 'sbb-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox build.

begin
  # Delete sandbox build
  api_instance.delete_sandbox_build(sandbox_group_id, build_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->delete_sandbox_build: #{e}"
end
```

#### Using the delete_sandbox_build_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_sandbox_build_with_http_info(sandbox_group_id, build_id)

```ruby
begin
  # Delete sandbox build
  data, status_code, headers = api_instance.delete_sandbox_build_with_http_info(sandbox_group_id, build_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->delete_sandbox_build_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **build_id** | **String** | The ID of the sandbox build. |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_sandbox_group_credential

> delete_sandbox_group_credential(sandbox_group_id, credential_id)

Delete sandbox group credential

Delete a credential from the sandbox group. Requires an admin. Repeated delete requests are accepted, including if the credential is already absent. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
credential_id = 'my-inference-key' # String | The ID of the credential. Must be unique within this sandbox group.

begin
  # Delete sandbox group credential
  api_instance.delete_sandbox_group_credential(sandbox_group_id, credential_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->delete_sandbox_group_credential: #{e}"
end
```

#### Using the delete_sandbox_group_credential_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id)

```ruby
begin
  # Delete sandbox group credential
  data, status_code, headers = api_instance.delete_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->delete_sandbox_group_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **credential_id** | **String** | The ID of the credential. Must be unique within this sandbox group. |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_sandbox_snapshot

> delete_sandbox_snapshot(sandbox_group_id, snapshot_id, opts)

Delete sandbox snapshot

Delete a snapshot. Sandboxes created from it are not affected. Returns HTTP 204 if the snapshot is already deleted or expired. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
snapshot_id = 'snp-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox snapshot.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox group belongs to.
}

begin
  # Delete sandbox snapshot
  api_instance.delete_sandbox_snapshot(sandbox_group_id, snapshot_id, opts)
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->delete_sandbox_snapshot: #{e}"
end
```

#### Using the delete_sandbox_snapshot_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_sandbox_snapshot_with_http_info(sandbox_group_id, snapshot_id, opts)

```ruby
begin
  # Delete sandbox snapshot
  data, status_code, headers = api_instance.delete_sandbox_snapshot_with_http_info(sandbox_group_id, snapshot_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->delete_sandbox_snapshot_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **snapshot_id** | **String** | The ID of the sandbox snapshot. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox group belongs to. | [optional] |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## expose_sandbox_port

> <CreateSandbox201ResponseAllOfExposedPortsInner> expose_sandbox_port(sandbox_id, port, opts)

Expose a sandbox port

Expose a port publicly. Works while the sandbox is creating, running, resuming, suspending or suspended; a sandbox without a running VM applies the port when it starts. Returns the same URL if already exposed. Changes propagate asynchronously. Render does not check application readiness.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
port = 56 # Integer | 
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Expose a sandbox port
  result = api_instance.expose_sandbox_port(sandbox_id, port, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->expose_sandbox_port: #{e}"
end
```

#### Using the expose_sandbox_port_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandbox201ResponseAllOfExposedPortsInner>, Integer, Hash)> expose_sandbox_port_with_http_info(sandbox_id, port, opts)

```ruby
begin
  # Expose a sandbox port
  data, status_code, headers = api_instance.expose_sandbox_port_with_http_info(sandbox_id, port, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandbox201ResponseAllOfExposedPortsInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->expose_sandbox_port_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **port** | **Integer** |  |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

[**CreateSandbox201ResponseAllOfExposedPortsInner**](CreateSandbox201ResponseAllOfExposedPortsInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## hide_sandbox_port

> hide_sandbox_port(sandbox_id, port, opts)

Hide a sandbox port

Hide a configured port without waking a suspended sandbox. Ports are hidden by default. Works in any status but errored. Succeeds if the port is already closed. While the sandbox has a running VM, returns only after routing to the port is revoked and its open connections, including WebSockets and streaming responses, are disconnected. If that can't be confirmed, the port stays closed and the request fails with a 503; retrying confirms again.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
port = 56 # Integer | 
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Hide a sandbox port
  api_instance.hide_sandbox_port(sandbox_id, port, opts)
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->hide_sandbox_port: #{e}"
end
```

#### Using the hide_sandbox_port_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> hide_sandbox_port_with_http_info(sandbox_id, port, opts)

```ruby
begin
  # Hide a sandbox port
  data, status_code, headers = api_instance.hide_sandbox_port_with_http_info(sandbox_id, port, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->hide_sandbox_port_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **port** | **Integer** |  |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandbox_builds

> <Array<SandboxBuildWithCursor>> list_sandbox_builds(sandbox_group_id, opts)

List sandbox builds

List builds in a sandbox group, newest first.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  name: 'name_example', # String | Filter for builds with exactly this image name.
  status: ['pending'] # Array<String> | Filter for builds with the specified statuses.
}

begin
  # List sandbox builds
  result = api_instance.list_sandbox_builds(sandbox_group_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_builds: #{e}"
end
```

#### Using the list_sandbox_builds_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SandboxBuildWithCursor>>, Integer, Hash)> list_sandbox_builds_with_http_info(sandbox_group_id, opts)

```ruby
begin
  # List sandbox builds
  data, status_code, headers = api_instance.list_sandbox_builds_with_http_info(sandbox_group_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SandboxBuildWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_builds_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **name** | **String** | Filter for builds with exactly this image name. | [optional] |
| **status** | [**Array&lt;String&gt;**](String.md) | Filter for builds with the specified statuses. | [optional] |

### Return type

[**Array&lt;SandboxBuildWithCursor&gt;**](SandboxBuildWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandbox_executions

> <Array<ExecutionWithCursor>> list_sandbox_executions(sandbox_id, opts)

List executions

List execution records for the sandbox, ordered by start time, newest first.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
opts = {
  owner_id: 'owner_id_example', # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List executions
  result = api_instance.list_sandbox_executions(sandbox_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_executions: #{e}"
end
```

#### Using the list_sandbox_executions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ExecutionWithCursor>>, Integer, Hash)> list_sandbox_executions_with_http_info(sandbox_id, opts)

```ruby
begin
  # List executions
  data, status_code, headers = api_instance.list_sandbox_executions_with_http_info(sandbox_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ExecutionWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_executions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;ExecutionWithCursor&gt;**](ExecutionWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandbox_group_credential_versions

> <Array<ListSandboxGroupCredentials200ResponseInnerVersion>> list_sandbox_group_credential_versions(sandbox_group_id, credential_id)

List sandbox credential versions

List retained credential versions, newest version ID first. Versions with identical settings and secret values share a fingerprint.  Render retains the current configuration and the three distinct prior configurations most recently active. When an older configuration is removed, all versions that refer to it are also removed. These endpoints do not return secret values. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
credential_id = 'my-inference-key' # String | The ID of the credential. Must be unique within this sandbox group.

begin
  # List sandbox credential versions
  result = api_instance.list_sandbox_group_credential_versions(sandbox_group_id, credential_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_group_credential_versions: #{e}"
end
```

#### Using the list_sandbox_group_credential_versions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListSandboxGroupCredentials200ResponseInnerVersion>>, Integer, Hash)> list_sandbox_group_credential_versions_with_http_info(sandbox_group_id, credential_id)

```ruby
begin
  # List sandbox credential versions
  data, status_code, headers = api_instance.list_sandbox_group_credential_versions_with_http_info(sandbox_group_id, credential_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListSandboxGroupCredentials200ResponseInnerVersion>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_group_credential_versions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **credential_id** | **String** | The ID of the credential. Must be unique within this sandbox group. |  |

### Return type

[**Array&lt;ListSandboxGroupCredentials200ResponseInnerVersion&gt;**](ListSandboxGroupCredentials200ResponseInnerVersion.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandbox_group_credentials

> <Array<ListSandboxGroupCredentials200ResponseInner>> list_sandbox_group_credentials(sandbox_group_id)

List sandbox group credentials

List credentials in the sandbox group, sorted by credential ID. Returns credential settings and metadata. These endpoints do not return secret values, including to admins. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.

begin
  # List sandbox group credentials
  result = api_instance.list_sandbox_group_credentials(sandbox_group_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_group_credentials: #{e}"
end
```

#### Using the list_sandbox_group_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<ListSandboxGroupCredentials200ResponseInner>>, Integer, Hash)> list_sandbox_group_credentials_with_http_info(sandbox_group_id)

```ruby
begin
  # List sandbox group credentials
  data, status_code, headers = api_instance.list_sandbox_group_credentials_with_http_info(sandbox_group_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<ListSandboxGroupCredentials200ResponseInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_group_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |

### Return type

[**Array&lt;ListSandboxGroupCredentials200ResponseInner&gt;**](ListSandboxGroupCredentials200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandbox_groups

> <Array<SandboxGroupWithCursor>> list_sandbox_groups(owner_id, opts)

List sandbox groups

List sandbox groups in a workspace, newest first. Returns up to 20 groups by default, with a maximum of 100. To fetch the next page, pass the last result's cursor as `cursor`. Continue until the response is empty. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace whose sandbox groups to return.
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of sandbox groups to return, between 1 and 100. Defaults to 20.
}

begin
  # List sandbox groups
  result = api_instance.list_sandbox_groups(owner_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_groups: #{e}"
end
```

#### Using the list_sandbox_groups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SandboxGroupWithCursor>>, Integer, Hash)> list_sandbox_groups_with_http_info(owner_id, opts)

```ruby
begin
  # List sandbox groups
  data, status_code, headers = api_instance.list_sandbox_groups_with_http_info(owner_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SandboxGroupWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_groups_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace whose sandbox groups to return. |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of sandbox groups to return, between 1 and 100. Defaults to 20. | [optional] |

### Return type

[**Array&lt;SandboxGroupWithCursor&gt;**](SandboxGroupWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandbox_ports

> <Array<CreateSandbox201ResponseAllOfExposedPortsInner>> list_sandbox_ports(sandbox_id, opts)

List exposed sandbox ports

List configured public ports and their HTTPS URLs. Returns an empty array if no ports are exposed.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # List exposed sandbox ports
  result = api_instance.list_sandbox_ports(sandbox_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_ports: #{e}"
end
```

#### Using the list_sandbox_ports_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<CreateSandbox201ResponseAllOfExposedPortsInner>>, Integer, Hash)> list_sandbox_ports_with_http_info(sandbox_id, opts)

```ruby
begin
  # List exposed sandbox ports
  data, status_code, headers = api_instance.list_sandbox_ports_with_http_info(sandbox_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<CreateSandbox201ResponseAllOfExposedPortsInner>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_ports_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

[**Array&lt;CreateSandbox201ResponseAllOfExposedPortsInner&gt;**](CreateSandbox201ResponseAllOfExposedPortsInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandbox_snapshots

> <Array<SandboxSnapshotWithCursor>> list_sandbox_snapshots(sandbox_group_id, owner_id, opts)

List sandbox snapshots

List snapshots in a sandbox group, newest first. Excludes expired and deleted snapshots. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
owner_id = 'owner_id_example' # String | The ID of the workspace whose snapshots to return.
opts = {
  name: 'name_example', # String | Filter for snapshots with exactly this name. Multiple snapshots can share a name; results include each version, newest first. When creating a sandbox with `snapshotName`, Render uses the most recently created snapshot with that name that is `available` and unexpired. 
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  status: ['creating'] # Array<String> | Filter for snapshots with the specified statuses.
}

begin
  # List sandbox snapshots
  result = api_instance.list_sandbox_snapshots(sandbox_group_id, owner_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_snapshots: #{e}"
end
```

#### Using the list_sandbox_snapshots_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SandboxSnapshotWithCursor>>, Integer, Hash)> list_sandbox_snapshots_with_http_info(sandbox_group_id, owner_id, opts)

```ruby
begin
  # List sandbox snapshots
  data, status_code, headers = api_instance.list_sandbox_snapshots_with_http_info(sandbox_group_id, owner_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SandboxSnapshotWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandbox_snapshots_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **owner_id** | **String** | The ID of the workspace whose snapshots to return. |  |
| **name** | **String** | Filter for snapshots with exactly this name. Multiple snapshots can share a name; results include each version, newest first. When creating a sandbox with &#x60;snapshotName&#x60;, Render uses the most recently created snapshot with that name that is &#x60;available&#x60; and unexpired.  | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **status** | [**Array&lt;String&gt;**](String.md) | Filter for snapshots with the specified statuses. | [optional] |

### Return type

[**Array&lt;SandboxSnapshotWithCursor&gt;**](SandboxSnapshotWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sandboxes

> <Array<SandboxWithCursor>> list_sandboxes(owner_id, opts)

List sandboxes

List sandboxes in a workspace. Each request must specify one workspace. Sandboxes run in the region of their sandbox group. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
owner_id = 'owner_id_example' # String | The ID of the workspace whose sandboxes to return.
opts = {
  sandbox_group_id: 'sbg-cph1rs3idesc73a2b2mg', # String | Filter for sandboxes in this group. The group must belong to the workspace specified by `ownerId`.
  name: 'name_example', # String | Filter for sandboxes with exactly this name. Names are not unique, so multiple sandboxes can match.
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  status: ['creating'] # Array<String> | Filter for sandboxes with the specified statuses. By default, returns all statuses except `terminated`. Include `terminated` explicitly to return terminated sandboxes. 
}

begin
  # List sandboxes
  result = api_instance.list_sandboxes(owner_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandboxes: #{e}"
end
```

#### Using the list_sandboxes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<SandboxWithCursor>>, Integer, Hash)> list_sandboxes_with_http_info(owner_id, opts)

```ruby
begin
  # List sandboxes
  data, status_code, headers = api_instance.list_sandboxes_with_http_info(owner_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<SandboxWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->list_sandboxes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace whose sandboxes to return. |  |
| **sandbox_group_id** | **String** | Filter for sandboxes in this group. The group must belong to the workspace specified by &#x60;ownerId&#x60;. | [optional] |
| **name** | **String** | Filter for sandboxes with exactly this name. Names are not unique, so multiple sandboxes can match. | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **status** | [**Array&lt;String&gt;**](String.md) | Filter for sandboxes with the specified statuses. By default, returns all statuses except &#x60;terminated&#x60;. Include &#x60;terminated&#x60; explicitly to return terminated sandboxes.  | [optional] |

### Return type

[**Array&lt;SandboxWithCursor&gt;**](SandboxWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## restore_sandbox_group_credential

> <ListSandboxGroupCredentials200ResponseInner> restore_sandbox_group_credential(sandbox_group_id, credential_id, restore_sandbox_group_credential_request)

Restore sandbox credential configuration

Restore a retained credential version, including its routing settings, injection settings, and secret value, as a new current version. Requires an admin.  The new version has a higher ID, records who restored it and when, and identifies the source in `restoredFromVersionId`. Its fingerprint matches the source version. Render retains the current configuration and the three distinct prior configurations most recently active. Removing an older configuration also removes all versions that refer to it.  The response confirms the configuration was saved. It does not confirm that credential injection is active for a particular sandbox.  These endpoints do not return secret values. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
credential_id = 'my-inference-key' # String | The ID of the credential. Must be unique within this sandbox group.
restore_sandbox_group_credential_request = RenderAPI::RestoreSandboxGroupCredentialRequest.new({version_id: 3.56}) # RestoreSandboxGroupCredentialRequest | 

begin
  # Restore sandbox credential configuration
  result = api_instance.restore_sandbox_group_credential(sandbox_group_id, credential_id, restore_sandbox_group_credential_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->restore_sandbox_group_credential: #{e}"
end
```

#### Using the restore_sandbox_group_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSandboxGroupCredentials200ResponseInner>, Integer, Hash)> restore_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id, restore_sandbox_group_credential_request)

```ruby
begin
  # Restore sandbox credential configuration
  data, status_code, headers = api_instance.restore_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id, restore_sandbox_group_credential_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSandboxGroupCredentials200ResponseInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->restore_sandbox_group_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **credential_id** | **String** | The ID of the credential. Must be unique within this sandbox group. |  |
| **restore_sandbox_group_credential_request** | [**RestoreSandboxGroupCredentialRequest**](RestoreSandboxGroupCredentialRequest.md) |  |  |

### Return type

[**ListSandboxGroupCredentials200ResponseInner**](ListSandboxGroupCredentials200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieve_sandbox

> <RetrieveSandbox200Response> retrieve_sandbox(sandbox_id, opts)

Retrieve sandbox

Retrieve the sandbox with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Retrieve sandbox
  result = api_instance.retrieve_sandbox(sandbox_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox: #{e}"
end
```

#### Using the retrieve_sandbox_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveSandbox200Response>, Integer, Hash)> retrieve_sandbox_with_http_info(sandbox_id, opts)

```ruby
begin
  # Retrieve sandbox
  data, status_code, headers = api_instance.retrieve_sandbox_with_http_info(sandbox_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveSandbox200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

[**RetrieveSandbox200Response**](RetrieveSandbox200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_sandbox_build

> <RetrieveSandboxBuild200Response> retrieve_sandbox_build(sandbox_group_id, build_id)

Retrieve sandbox build

Retrieve a build by ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
build_id = 'sbb-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox build.

begin
  # Retrieve sandbox build
  result = api_instance.retrieve_sandbox_build(sandbox_group_id, build_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_build: #{e}"
end
```

#### Using the retrieve_sandbox_build_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveSandboxBuild200Response>, Integer, Hash)> retrieve_sandbox_build_with_http_info(sandbox_group_id, build_id)

```ruby
begin
  # Retrieve sandbox build
  data, status_code, headers = api_instance.retrieve_sandbox_build_with_http_info(sandbox_group_id, build_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveSandboxBuild200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_build_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **build_id** | **String** | The ID of the sandbox build. |  |

### Return type

[**RetrieveSandboxBuild200Response**](RetrieveSandboxBuild200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_sandbox_execution

> <RetrieveSandboxExecution200Response> retrieve_sandbox_execution(sandbox_id, exec_id, opts)

Retrieve execution

Retrieve one execution record for the sandbox.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
exec_id = 'exe-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox execution.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Retrieve execution
  result = api_instance.retrieve_sandbox_execution(sandbox_id, exec_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_execution: #{e}"
end
```

#### Using the retrieve_sandbox_execution_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveSandboxExecution200Response>, Integer, Hash)> retrieve_sandbox_execution_with_http_info(sandbox_id, exec_id, opts)

```ruby
begin
  # Retrieve execution
  data, status_code, headers = api_instance.retrieve_sandbox_execution_with_http_info(sandbox_id, exec_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveSandboxExecution200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_execution_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **exec_id** | **String** | The ID of the sandbox execution. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

[**RetrieveSandboxExecution200Response**](RetrieveSandboxExecution200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_sandbox_group

> <CreateSandboxGroup201Response> retrieve_sandbox_group(sandbox_group_id)

Retrieve sandbox group

Retrieve a sandbox group by ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.

begin
  # Retrieve sandbox group
  result = api_instance.retrieve_sandbox_group(sandbox_group_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_group: #{e}"
end
```

#### Using the retrieve_sandbox_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandboxGroup201Response>, Integer, Hash)> retrieve_sandbox_group_with_http_info(sandbox_group_id)

```ruby
begin
  # Retrieve sandbox group
  data, status_code, headers = api_instance.retrieve_sandbox_group_with_http_info(sandbox_group_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandboxGroup201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |

### Return type

[**CreateSandboxGroup201Response**](CreateSandboxGroup201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_sandbox_group_credential

> <ListSandboxGroupCredentials200ResponseInner> retrieve_sandbox_group_credential(sandbox_group_id, credential_id)

Retrieve sandbox group credential

Retrieve the settings and metadata for a credential in this sandbox group. These endpoints do not return secret values, including to admins. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
credential_id = 'my-inference-key' # String | The ID of the credential. Must be unique within this sandbox group.

begin
  # Retrieve sandbox group credential
  result = api_instance.retrieve_sandbox_group_credential(sandbox_group_id, credential_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_group_credential: #{e}"
end
```

#### Using the retrieve_sandbox_group_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSandboxGroupCredentials200ResponseInner>, Integer, Hash)> retrieve_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id)

```ruby
begin
  # Retrieve sandbox group credential
  data, status_code, headers = api_instance.retrieve_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSandboxGroupCredentials200ResponseInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_group_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **credential_id** | **String** | The ID of the credential. Must be unique within this sandbox group. |  |

### Return type

[**ListSandboxGroupCredentials200ResponseInner**](ListSandboxGroupCredentials200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_sandbox_port

> <CreateSandbox201ResponseAllOfExposedPortsInner> retrieve_sandbox_port(sandbox_id, port, opts)

Retrieve an exposed sandbox port

Return the configured HTTPS URL without changing exposure or checking application readiness.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
port = 56 # Integer | 
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Retrieve an exposed sandbox port
  result = api_instance.retrieve_sandbox_port(sandbox_id, port, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_port: #{e}"
end
```

#### Using the retrieve_sandbox_port_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandbox201ResponseAllOfExposedPortsInner>, Integer, Hash)> retrieve_sandbox_port_with_http_info(sandbox_id, port, opts)

```ruby
begin
  # Retrieve an exposed sandbox port
  data, status_code, headers = api_instance.retrieve_sandbox_port_with_http_info(sandbox_id, port, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandbox201ResponseAllOfExposedPortsInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_port_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **port** | **Integer** |  |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

[**CreateSandbox201ResponseAllOfExposedPortsInner**](CreateSandbox201ResponseAllOfExposedPortsInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieve_sandbox_snapshot

> <RetrieveSandboxSnapshot200Response> retrieve_sandbox_snapshot(sandbox_group_id, snapshot_id, opts)

Retrieve sandbox snapshot

Retrieve a snapshot by ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
snapshot_id = 'snp-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox snapshot.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox group belongs to.
}

begin
  # Retrieve sandbox snapshot
  result = api_instance.retrieve_sandbox_snapshot(sandbox_group_id, snapshot_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_snapshot: #{e}"
end
```

#### Using the retrieve_sandbox_snapshot_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrieveSandboxSnapshot200Response>, Integer, Hash)> retrieve_sandbox_snapshot_with_http_info(sandbox_group_id, snapshot_id, opts)

```ruby
begin
  # Retrieve sandbox snapshot
  data, status_code, headers = api_instance.retrieve_sandbox_snapshot_with_http_info(sandbox_group_id, snapshot_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrieveSandboxSnapshot200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->retrieve_sandbox_snapshot_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **snapshot_id** | **String** | The ID of the sandbox snapshot. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox group belongs to. | [optional] |

### Return type

[**RetrieveSandboxSnapshot200Response**](RetrieveSandboxSnapshot200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## stop_sandbox_execution

> stop_sandbox_execution(sandbox_id, exec_id, opts)

Stop execution

Stop a running command without terminating the sandbox. This operation is idempotent when the command has already finished. File-transfer executions cannot be stopped with this endpoint. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
exec_id = 'exe-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox execution.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Stop execution
  api_instance.stop_sandbox_execution(sandbox_id, exec_id, opts)
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->stop_sandbox_execution: #{e}"
end
```

#### Using the stop_sandbox_execution_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> stop_sandbox_execution_with_http_info(sandbox_id, exec_id, opts)

```ruby
begin
  # Stop execution
  data, status_code, headers = api_instance.stop_sandbox_execution_with_http_info(sandbox_id, exec_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->stop_sandbox_execution_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **exec_id** | **String** | The ID of the sandbox execution. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## suspend_sandbox

> suspend_sandbox(sandbox_id, opts)

Suspend sandbox

Suspend the running sandbox with the provided ID. Returns HTTP 202 after the sandbox starts suspending, or if it is already `suspending` or `suspended`. Retrieve the sandbox until its status is `suspended`. Open commands and connections end. The next connection resumes the sandbox. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Suspend sandbox
  api_instance.suspend_sandbox(sandbox_id, opts)
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->suspend_sandbox: #{e}"
end
```

#### Using the suspend_sandbox_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> suspend_sandbox_with_http_info(sandbox_id, opts)

```ruby
begin
  # Suspend sandbox
  data, status_code, headers = api_instance.suspend_sandbox_with_http_info(sandbox_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->suspend_sandbox_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## terminate_sandbox

> terminate_sandbox(sandbox_id, opts)

Terminate sandbox

Terminate the sandbox with the provided ID. Returns HTTP 204 even if the sandbox is already terminated. You can also terminate a sandbox while it is starting (`creating`). 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_id = 'sbx-1cd4gcph1rs3idesc73a2b2mg' # String | The ID of the sandbox.
opts = {
  owner_id: 'owner_id_example' # String | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox's workspace. If omitted, Render determines the workspace from the sandbox ID.
}

begin
  # Terminate sandbox
  api_instance.terminate_sandbox(sandbox_id, opts)
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->terminate_sandbox: #{e}"
end
```

#### Using the terminate_sandbox_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> terminate_sandbox_with_http_info(sandbox_id, opts)

```ruby
begin
  # Terminate sandbox
  data, status_code, headers = api_instance.terminate_sandbox_with_http_info(sandbox_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->terminate_sandbox_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. If provided, it must match the sandbox&#39;s workspace. If omitted, Render determines the workspace from the sandbox ID. | [optional] |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_sandbox_group

> <CreateSandboxGroup201Response> update_sandbox_group(sandbox_group_id, update_sandbox_group_request)

Update sandbox group

Update a sandbox group's concurrency limit. The response contains the effective limit after applying Render's limit for the workspace. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
update_sandbox_group_request = RenderAPI::UpdateSandboxGroupRequest.new({concurrency_limit: 10}) # UpdateSandboxGroupRequest | 

begin
  # Update sandbox group
  result = api_instance.update_sandbox_group(sandbox_group_id, update_sandbox_group_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->update_sandbox_group: #{e}"
end
```

#### Using the update_sandbox_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSandboxGroup201Response>, Integer, Hash)> update_sandbox_group_with_http_info(sandbox_group_id, update_sandbox_group_request)

```ruby
begin
  # Update sandbox group
  data, status_code, headers = api_instance.update_sandbox_group_with_http_info(sandbox_group_id, update_sandbox_group_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSandboxGroup201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->update_sandbox_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **update_sandbox_group_request** | [**UpdateSandboxGroupRequest**](UpdateSandboxGroupRequest.md) |  |  |

### Return type

[**CreateSandboxGroup201Response**](CreateSandboxGroup201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_sandbox_group_credential

> <ListSandboxGroupCredentials200ResponseInner> update_sandbox_group_credential(sandbox_group_id, credential_id, update_sandbox_group_credential_request)

Update sandbox group credential

Update a credential. Developers can change `injection`, `methods`, `paths`, and `enabled`. Changing `domain` or `value` requires an admin.  Omitted top-level fields keep their current values. Providing `injection` replaces the entire object. Its `template` defaults to `${SECRET}` when omitted. An empty `methods` or `paths` list removes that filter. Providing `value` creates a new version. The combined serialized size of current credential settings and secret values in the group must remain within 200 KiB (204800 bytes).  The response confirms the configuration was saved. It does not confirm that credential injection is active for a particular sandbox. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::SandboxesApi.new
sandbox_group_id = 'sbg-cph1rs3idesc73a2b2mg' # String | The ID of the sandbox group.
credential_id = 'my-inference-key' # String | The ID of the credential. Must be unique within this sandbox group.
update_sandbox_group_credential_request = RenderAPI::UpdateSandboxGroupCredentialRequest.new # UpdateSandboxGroupCredentialRequest | 

begin
  # Update sandbox group credential
  result = api_instance.update_sandbox_group_credential(sandbox_group_id, credential_id, update_sandbox_group_credential_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->update_sandbox_group_credential: #{e}"
end
```

#### Using the update_sandbox_group_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSandboxGroupCredentials200ResponseInner>, Integer, Hash)> update_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id, update_sandbox_group_credential_request)

```ruby
begin
  # Update sandbox group credential
  data, status_code, headers = api_instance.update_sandbox_group_credential_with_http_info(sandbox_group_id, credential_id, update_sandbox_group_credential_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSandboxGroupCredentials200ResponseInner>
rescue RenderAPI::ApiError => e
  puts "Error when calling SandboxesApi->update_sandbox_group_credential_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **credential_id** | **String** | The ID of the credential. Must be unique within this sandbox group. |  |
| **update_sandbox_group_credential_request** | [**UpdateSandboxGroupCredentialRequest**](UpdateSandboxGroupCredentialRequest.md) |  |  |

### Return type

[**ListSandboxGroupCredentials200ResponseInner**](ListSandboxGroupCredentials200ResponseInner.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

