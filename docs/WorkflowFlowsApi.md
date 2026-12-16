# RenderAPI::WorkflowFlowsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_flow_run**](WorkflowFlowsApi.md#cancel_flow_run) | **DELETE** /flow-runs/{flowRunId} | Cancel flow run |
| [**deliver_flow_run_signal**](WorkflowFlowsApi.md#deliver_flow_run_signal) | **POST** /flow-runs/{flowRunId}/signals/{channelName} | Deliver flow run signal |
| [**get_flow**](WorkflowFlowsApi.md#get_flow) | **GET** /flows/{flowId} | Retrieve flow |
| [**get_flow_run**](WorkflowFlowsApi.md#get_flow_run) | **GET** /flow-runs/{flowRunId} | Retrieve flow run |
| [**get_flow_run_step**](WorkflowFlowsApi.md#get_flow_run_step) | **GET** /flow-runs/{flowRunId}/steps/{stepSeq} | Retrieve flow run step |
| [**get_flow_run_step_attempt**](WorkflowFlowsApi.md#get_flow_run_step_attempt) | **GET** /flow-runs/{flowRunId}/steps/{stepSeq}/attempts/{attempt} | Retrieve recorded failed step attempt |
| [**list_flow_run_steps**](WorkflowFlowsApi.md#list_flow_run_steps) | **GET** /flow-runs/{flowRunId}/steps | List flow run steps |
| [**list_flow_runs**](WorkflowFlowsApi.md#list_flow_runs) | **GET** /flow-runs | List flow runs |
| [**list_flows**](WorkflowFlowsApi.md#list_flows) | **GET** /flows | List flows |
| [**start_flow_run**](WorkflowFlowsApi.md#start_flow_run) | **POST** /flow-runs | Start flow run |


## cancel_flow_run

> cancel_flow_run(flow_run_id)

Cancel flow run

Cancel a running flow run with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
flow_run_id = 'frn-d0hp8fs9c44c73a6f1qg' # String | The ID of the flow run

begin
  # Cancel flow run
  api_instance.cancel_flow_run(flow_run_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->cancel_flow_run: #{e}"
end
```

#### Using the cancel_flow_run_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> cancel_flow_run_with_http_info(flow_run_id)

```ruby
begin
  # Cancel flow run
  data, status_code, headers = api_instance.cancel_flow_run_with_http_info(flow_run_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->cancel_flow_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_run_id** | **String** | The ID of the flow run |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## deliver_flow_run_signal

> <DeliverFlowRunSignal201Response> deliver_flow_run_signal(flow_run_id, channel_name, opts)

Deliver flow run signal

Deliver a signal to an active flow run on the provided channel. The flow receives the signal's payload when it waits on that channel. Returns 404 if the flow run doesn't exist, and 409 if it has already finished.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
flow_run_id = 'frn-d0hp8fs9c44c73a6f1qg' # String | The ID of the flow run
channel_name = 'approval' # String | The channel to deliver the signal on. The flow receives it by waiting on this channel. Use 1 to 128 letters, digits, spaces, `.`, `_` or `-`. URL-encode spaces, as in `hello%20world`.
opts = {
  deliver_flow_run_signal_request: RenderAPI::DeliverFlowRunSignalRequest.new # DeliverFlowRunSignalRequest | 
}

begin
  # Deliver flow run signal
  result = api_instance.deliver_flow_run_signal(flow_run_id, channel_name, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->deliver_flow_run_signal: #{e}"
end
```

#### Using the deliver_flow_run_signal_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeliverFlowRunSignal201Response>, Integer, Hash)> deliver_flow_run_signal_with_http_info(flow_run_id, channel_name, opts)

```ruby
begin
  # Deliver flow run signal
  data, status_code, headers = api_instance.deliver_flow_run_signal_with_http_info(flow_run_id, channel_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeliverFlowRunSignal201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->deliver_flow_run_signal_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_run_id** | **String** | The ID of the flow run |  |
| **channel_name** | **String** | The channel to deliver the signal on. The flow receives it by waiting on this channel. Use 1 to 128 letters, digits, spaces, &#x60;.&#x60;, &#x60;_&#x60; or &#x60;-&#x60;. URL-encode spaces, as in &#x60;hello%20world&#x60;. |  |
| **deliver_flow_run_signal_request** | [**DeliverFlowRunSignalRequest**](DeliverFlowRunSignalRequest.md) |  | [optional] |

### Return type

[**DeliverFlowRunSignal201Response**](DeliverFlowRunSignal201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_flow

> <GetFlow200Response> get_flow(flow_id)

Retrieve flow

Retrieve the workflow flow with the provided ID.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
flow_id = 'flw-d0hp8fs9c44c73a6f1qg' # String | The ID of the flow

begin
  # Retrieve flow
  result = api_instance.get_flow(flow_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow: #{e}"
end
```

#### Using the get_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetFlow200Response>, Integer, Hash)> get_flow_with_http_info(flow_id)

```ruby
begin
  # Retrieve flow
  data, status_code, headers = api_instance.get_flow_with_http_info(flow_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetFlow200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | The ID of the flow |  |

### Return type

[**GetFlow200Response**](GetFlow200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_flow_run

> <GetFlowRun200Response> get_flow_run(flow_run_id)

Retrieve flow run

Retrieve the flow run with the provided ID, including its input and results.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
flow_run_id = 'frn-d0hp8fs9c44c73a6f1qg' # String | The ID of the flow run

begin
  # Retrieve flow run
  result = api_instance.get_flow_run(flow_run_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow_run: #{e}"
end
```

#### Using the get_flow_run_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetFlowRun200Response>, Integer, Hash)> get_flow_run_with_http_info(flow_run_id)

```ruby
begin
  # Retrieve flow run
  data, status_code, headers = api_instance.get_flow_run_with_http_info(flow_run_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetFlowRun200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_run_id** | **String** | The ID of the flow run |  |

### Return type

[**GetFlowRun200Response**](GetFlowRun200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_flow_run_step

> <GetFlowRunStep200Response> get_flow_run_step(flow_run_id, step_seq, opts)

Retrieve flow run step

Retrieve a single step of a flow run, including its input, result and error. A sequence number can cover more than one step, so pass the `stepKey` the step listing reported to address one of those.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
flow_run_id = 'frn-d0hp8fs9c44c73a6f1qg' # String | The ID of the flow run
step_seq = 56 # Integer | The sequence number of the step within its flow run
opts = {
  step_key: 'step_key_example', # String | The SDK's key for the step, as `stepKey` reports it in the step listing. Steps that share a sequence number are told apart by it. Omit it for a step the SDK recorded without one.
  include_attempts: true # Boolean | 
}

begin
  # Retrieve flow run step
  result = api_instance.get_flow_run_step(flow_run_id, step_seq, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow_run_step: #{e}"
end
```

#### Using the get_flow_run_step_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetFlowRunStep200Response>, Integer, Hash)> get_flow_run_step_with_http_info(flow_run_id, step_seq, opts)

```ruby
begin
  # Retrieve flow run step
  data, status_code, headers = api_instance.get_flow_run_step_with_http_info(flow_run_id, step_seq, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetFlowRunStep200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow_run_step_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_run_id** | **String** | The ID of the flow run |  |
| **step_seq** | **Integer** | The sequence number of the step within its flow run |  |
| **step_key** | **String** | The SDK&#39;s key for the step, as &#x60;stepKey&#x60; reports it in the step listing. Steps that share a sequence number are told apart by it. Omit it for a step the SDK recorded without one. | [optional] |
| **include_attempts** | **Boolean** |  | [optional] |

### Return type

[**GetFlowRunStep200Response**](GetFlowRunStep200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_flow_run_step_attempt

> <GetFlowRunStepAttempt200Response> get_flow_run_step_attempt(flow_run_id, step_seq, attempt, opts)

Retrieve recorded failed step attempt

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
flow_run_id = 'frn-d0hp8fs9c44c73a6f1qg' # String | The ID of the flow run
step_seq = 56 # Integer | The sequence number of the step within its flow run
attempt = 789 # Integer | 
opts = {
  step_key: 'step_key_example' # String | The SDK's key for the step, as `stepKey` reports it in the step listing. Steps that share a sequence number are told apart by it. Omit it for a step the SDK recorded without one.
}

begin
  # Retrieve recorded failed step attempt
  result = api_instance.get_flow_run_step_attempt(flow_run_id, step_seq, attempt, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow_run_step_attempt: #{e}"
end
```

#### Using the get_flow_run_step_attempt_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetFlowRunStepAttempt200Response>, Integer, Hash)> get_flow_run_step_attempt_with_http_info(flow_run_id, step_seq, attempt, opts)

```ruby
begin
  # Retrieve recorded failed step attempt
  data, status_code, headers = api_instance.get_flow_run_step_attempt_with_http_info(flow_run_id, step_seq, attempt, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetFlowRunStepAttempt200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->get_flow_run_step_attempt_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_run_id** | **String** | The ID of the flow run |  |
| **step_seq** | **Integer** | The sequence number of the step within its flow run |  |
| **attempt** | **Integer** |  |  |
| **step_key** | **String** | The SDK&#39;s key for the step, as &#x60;stepKey&#x60; reports it in the step listing. Steps that share a sequence number are told apart by it. Omit it for a step the SDK recorded without one. | [optional] |

### Return type

[**GetFlowRunStepAttempt200Response**](GetFlowRunStepAttempt200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_flow_run_steps

> <ListFlowRunSteps200Response> list_flow_run_steps(flow_run_id, opts)

List flow run steps

List the steps a flow run has recorded, in the order the flow started them. A page can hold fewer than `limit` steps and still have more after it, so page until `hasMore` is false.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
flow_run_id = 'frn-d0hp8fs9c44c73a6f1qg' # String | The ID of the flow run
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List flow run steps
  result = api_instance.list_flow_run_steps(flow_run_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->list_flow_run_steps: #{e}"
end
```

#### Using the list_flow_run_steps_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListFlowRunSteps200Response>, Integer, Hash)> list_flow_run_steps_with_http_info(flow_run_id, opts)

```ruby
begin
  # List flow run steps
  data, status_code, headers = api_instance.list_flow_run_steps_with_http_info(flow_run_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListFlowRunSteps200Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->list_flow_run_steps_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_run_id** | **String** | The ID of the flow run |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**ListFlowRunSteps200Response**](ListFlowRunSteps200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_flow_runs

> <Array<FlowRunWithCursor>> list_flow_runs(opts)

List flow runs

List flow runs that match the provided filters. If no filters are provided, all flow runs accessible by the authenticated user are returned.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  flow_slug: ['inner_example'], # Array<String> | An array of flow slugs in the format workflow-slug/flow-name. An optional version can be appended (workflow-slug/flow-name:version). If no version is provided, the latest version is used.
  flow_id: ['inner_example'], # Array<String> | An array of flow IDs
  status: ['pending'], # Array<String> | An array of flow run statuses to filter on
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  workflow_version_id: ['inner_example'], # Array<String> | An array of workflow version IDs
  workflow_id: ['inner_example'] # Array<String> | An array of workflow IDs
}

begin
  # List flow runs
  result = api_instance.list_flow_runs(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->list_flow_runs: #{e}"
end
```

#### Using the list_flow_runs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<FlowRunWithCursor>>, Integer, Hash)> list_flow_runs_with_http_info(opts)

```ruby
begin
  # List flow runs
  data, status_code, headers = api_instance.list_flow_runs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<FlowRunWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->list_flow_runs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **flow_slug** | [**Array&lt;String&gt;**](String.md) | An array of flow slugs in the format workflow-slug/flow-name. An optional version can be appended (workflow-slug/flow-name:version). If no version is provided, the latest version is used. | [optional] |
| **flow_id** | [**Array&lt;String&gt;**](String.md) | An array of flow IDs | [optional] |
| **status** | [**Array&lt;String&gt;**](String.md) | An array of flow run statuses to filter on | [optional] |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **workflow_version_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow version IDs | [optional] |
| **workflow_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow IDs | [optional] |

### Return type

[**Array&lt;FlowRunWithCursor&gt;**](FlowRunWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_flows

> <Array<FlowWithCursor>> list_flows(opts)

List flows

List workflow flows that match the provided filters. If no filters are provided, all flow definitions accessible by the authenticated user are returned.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
opts = {
  owner_id: ['inner_example'], # Array<String> | The ID of the workspaces to return resources for
  flow_slug: ['inner_example'], # Array<String> | An array of flow slugs in the format workflow-slug/flow-name. An optional version can be appended (workflow-slug/flow-name:version). If no version is provided, the latest version is used.
  workflow_version_id: ['inner_example'], # Array<String> | An array of workflow version IDs
  workflow_id: ['inner_example'], # Array<String> | An array of workflow IDs
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56 # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
}

begin
  # List flows
  result = api_instance.list_flows(opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->list_flows: #{e}"
end
```

#### Using the list_flows_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<FlowWithCursor>>, Integer, Hash)> list_flows_with_http_info(opts)

```ruby
begin
  # List flows
  data, status_code, headers = api_instance.list_flows_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<FlowWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->list_flows_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | [**Array&lt;String&gt;**](String.md) | The ID of the workspaces to return resources for | [optional] |
| **flow_slug** | [**Array&lt;String&gt;**](String.md) | An array of flow slugs in the format workflow-slug/flow-name. An optional version can be appended (workflow-slug/flow-name:version). If no version is provided, the latest version is used. | [optional] |
| **workflow_version_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow version IDs | [optional] |
| **workflow_id** | [**Array&lt;String&gt;**](String.md) | An array of workflow IDs | [optional] |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |

### Return type

[**Array&lt;FlowWithCursor&gt;**](FlowWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## start_flow_run

> <StartFlowRun202Response> start_flow_run(start_flow_run_request)

Start flow run

Starts a run of the workflow flow with the provided slug, passing the provided input data.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::WorkflowFlowsApi.new
start_flow_run_request = RenderAPI::StartFlowRunRequest.new({flow: 'my-workflow-slug/my-flow', input: 3.56}) # StartFlowRunRequest | 

begin
  # Start flow run
  result = api_instance.start_flow_run(start_flow_run_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->start_flow_run: #{e}"
end
```

#### Using the start_flow_run_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<StartFlowRun202Response>, Integer, Hash)> start_flow_run_with_http_info(start_flow_run_request)

```ruby
begin
  # Start flow run
  data, status_code, headers = api_instance.start_flow_run_with_http_info(start_flow_run_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <StartFlowRun202Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling WorkflowFlowsApi->start_flow_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_flow_run_request** | [**StartFlowRunRequest**](StartFlowRunRequest.md) |  |  |

### Return type

[**StartFlowRun202Response**](StartFlowRun202Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

