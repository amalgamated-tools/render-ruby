# RenderAPI::OneOffJobsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_job**](OneOffJobsApi.md#cancel_job) | **POST** /services/{serviceId}/jobs/{jobId}/cancel | Cancel running job |
| [**list_job**](OneOffJobsApi.md#list_job) | **GET** /services/{serviceId}/jobs | List jobs |
| [**post_job**](OneOffJobsApi.md#post_job) | **POST** /services/{serviceId}/jobs | Create job |
| [**retrieve_job**](OneOffJobsApi.md#retrieve_job) | **GET** /services/{serviceId}/jobs/{jobId} | Retrieve job |


## cancel_job

> <PostJob201Response> cancel_job(service_id, job_id)

Cancel running job

Cancel a particular one-off job for a particular service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::OneOffJobsApi.new
service_id = 'service_id_example' # String | The ID of the service
job_id = 'job-cph1rs3idesc73a2b2mg' # String | The ID of the job

begin
  # Cancel running job
  result = api_instance.cancel_job(service_id, job_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->cancel_job: #{e}"
end
```

#### Using the cancel_job_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostJob201Response>, Integer, Hash)> cancel_job_with_http_info(service_id, job_id)

```ruby
begin
  # Cancel running job
  data, status_code, headers = api_instance.cancel_job_with_http_info(service_id, job_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostJob201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->cancel_job_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **job_id** | **String** | The ID of the job |  |

### Return type

[**PostJob201Response**](PostJob201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_job

> <Array<JobWithCursor>> list_job(service_id, opts)

List jobs

List jobs for the provided service that match the provided filters. If no filters are provided, all jobs for the service are returned. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::OneOffJobsApi.new
service_id = 'service_id_example' # String | The ID of the service
opts = {
  cursor: 'cursor_example', # String | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  limit: 56, # Integer | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination).
  status: ['pending'], # Array<String> | Filter for the status of the job (`pending`, `running`, `succeeded`, `failed`, or `canceled`)
  created_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for jobs created before a certain time (specified as an ISO 8601 timestamp)
  created_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for jobs created after a certain time (specified as an ISO 8601 timestamp)
  started_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for jobs started before a certain time (specified as an ISO 8601 timestamp)
  started_after: Time.parse('2021-02-17T08:15:30Z'), # Time | Filter for jobs started after a certain time (specified as an ISO 8601 timestamp)
  finished_before: Time.parse('2021-06-17T08:15:30Z'), # Time | Filter for jobs finished before a certain time (specified as an ISO 8601 timestamp)
  finished_after: Time.parse('2021-02-17T08:15:30Z') # Time | Filter for jobs finished after a certain time (specified as an ISO 8601 timestamp)
}

begin
  # List jobs
  result = api_instance.list_job(service_id, opts)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->list_job: #{e}"
end
```

#### Using the list_job_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<JobWithCursor>>, Integer, Hash)> list_job_with_http_info(service_id, opts)

```ruby
begin
  # List jobs
  data, status_code, headers = api_instance.list_job_with_http_info(service_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<JobWithCursor>>
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->list_job_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **cursor** | **String** | The position in the result list to start from when fetching paginated results. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional] |
| **limit** | **Integer** | The maximum number of items to return. For details, see [Pagination](https://api-docs.render.com/reference/pagination). | [optional][default to 20] |
| **status** | [**Array&lt;String&gt;**](String.md) | Filter for the status of the job (&#x60;pending&#x60;, &#x60;running&#x60;, &#x60;succeeded&#x60;, &#x60;failed&#x60;, or &#x60;canceled&#x60;) | [optional] |
| **created_before** | **Time** | Filter for jobs created before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **created_after** | **Time** | Filter for jobs created after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **started_before** | **Time** | Filter for jobs started before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **started_after** | **Time** | Filter for jobs started after a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **finished_before** | **Time** | Filter for jobs finished before a certain time (specified as an ISO 8601 timestamp) | [optional] |
| **finished_after** | **Time** | Filter for jobs finished after a certain time (specified as an ISO 8601 timestamp) | [optional] |

### Return type

[**Array&lt;JobWithCursor&gt;**](JobWithCursor.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## post_job

> <PostJob201Response> post_job(service_id, post_job_request)

Create job

Create a one-off job using the provided service. For details, see [One-Off Jobs](https://render.com/docs/one-off-jobs). 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::OneOffJobsApi.new
service_id = 'service_id_example' # String | The ID of the service
post_job_request = RenderAPI::PostJobRequest.new({start_command: 'start_command_example'}) # PostJobRequest | 

begin
  # Create job
  result = api_instance.post_job(service_id, post_job_request)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->post_job: #{e}"
end
```

#### Using the post_job_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostJob201Response>, Integer, Hash)> post_job_with_http_info(service_id, post_job_request)

```ruby
begin
  # Create job
  data, status_code, headers = api_instance.post_job_with_http_info(service_id, post_job_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostJob201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->post_job_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **post_job_request** | [**PostJobRequest**](PostJobRequest.md) |  |  |

### Return type

[**PostJob201Response**](PostJob201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieve_job

> <PostJob201Response> retrieve_job(service_id, job_id)

Retrieve job

Retrieve the details of a particular one-off job for a particular service. 

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::OneOffJobsApi.new
service_id = 'service_id_example' # String | The ID of the service
job_id = 'job-cph1rs3idesc73a2b2mg' # String | The ID of the job

begin
  # Retrieve job
  result = api_instance.retrieve_job(service_id, job_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->retrieve_job: #{e}"
end
```

#### Using the retrieve_job_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostJob201Response>, Integer, Hash)> retrieve_job_with_http_info(service_id, job_id)

```ruby
begin
  # Retrieve job
  data, status_code, headers = api_instance.retrieve_job_with_http_info(service_id, job_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostJob201Response>
rescue RenderAPI::ApiError => e
  puts "Error when calling OneOffJobsApi->retrieve_job_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service_id** | **String** | The ID of the service |  |
| **job_id** | **String** | The ID of the job |  |

### Return type

[**PostJob201Response**](PostJob201Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

