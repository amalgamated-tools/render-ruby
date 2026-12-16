# RenderAPI::ServicesCronJobsApi

All URIs are relative to *https://api.render.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_cron_job_run**](ServicesCronJobsApi.md#cancel_cron_job_run) | **DELETE** /cron-jobs/{cronJobId}/runs | Cancel running cron job |
| [**run_cron_job**](ServicesCronJobsApi.md#run_cron_job) | **POST** /cron-jobs/{cronJobId}/runs | Trigger cron job run |


## cancel_cron_job_run

> cancel_cron_job_run(cron_job_id)

Cancel running cron job

Cancel a currently running cron job.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesCronJobsApi.new
cron_job_id = 'cron_job_id_example' # String | The ID of the cron job

begin
  # Cancel running cron job
  api_instance.cancel_cron_job_run(cron_job_id)
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesCronJobsApi->cancel_cron_job_run: #{e}"
end
```

#### Using the cancel_cron_job_run_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> cancel_cron_job_run_with_http_info(cron_job_id)

```ruby
begin
  # Cancel running cron job
  data, status_code, headers = api_instance.cancel_cron_job_run_with_http_info(cron_job_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesCronJobsApi->cancel_cron_job_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cron_job_id** | **String** | The ID of the cron job |  |

### Return type

nil (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## run_cron_job

> <CronJobRun> run_cron_job(cron_job_id)

Trigger cron job run

Trigger a run for a cron job and cancel any active runs.

### Examples

```ruby
require 'time'
require 'render_api'
# setup authorization
RenderAPI.configure do |config|
  # Configure Bearer authorization: BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = RenderAPI::ServicesCronJobsApi.new
cron_job_id = 'cron_job_id_example' # String | The ID of the cron job

begin
  # Trigger cron job run
  result = api_instance.run_cron_job(cron_job_id)
  p result
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesCronJobsApi->run_cron_job: #{e}"
end
```

#### Using the run_cron_job_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CronJobRun>, Integer, Hash)> run_cron_job_with_http_info(cron_job_id)

```ruby
begin
  # Trigger cron job run
  data, status_code, headers = api_instance.run_cron_job_with_http_info(cron_job_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CronJobRun>
rescue RenderAPI::ApiError => e
  puts "Error when calling ServicesCronJobsApi->run_cron_job_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cron_job_id** | **String** | The ID of the cron job |  |

### Return type

[**CronJobRun**](CronJobRun.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

