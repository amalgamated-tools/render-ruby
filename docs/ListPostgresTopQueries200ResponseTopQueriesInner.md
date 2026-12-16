# RenderAPI::ListPostgresTopQueries200ResponseTopQueriesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query_id** | **String** |  | [optional] |
| **query** | **String** |  | [optional] |
| **calls** | **Integer** |  | [optional] |
| **total_time_ms** | **Float** |  | [optional] |
| **min_time_ms** | **Float** |  | [optional] |
| **max_time_ms** | **Float** |  | [optional] |
| **mean_time_ms** | **Float** |  | [optional] |
| **stddev_time_ms** | **Float** |  | [optional] |
| **rows** | **Integer** |  | [optional] |
| **shared_blocks_hit** | **Integer** |  | [optional] |
| **shared_blocks_read** | **Integer** |  | [optional] |
| **shared_blocks_dirtied** | **Integer** |  | [optional] |
| **shared_blocks_written** | **Integer** |  | [optional] |
| **local_blocks_hit** | **Integer** |  | [optional] |
| **local_blocks_read** | **Integer** |  | [optional] |
| **local_blocks_dirtied** | **Integer** |  | [optional] |
| **local_blocks_written** | **Integer** |  | [optional] |
| **temp_blocks_read** | **Integer** |  | [optional] |
| **temp_blocks_written** | **Integer** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListPostgresTopQueries200ResponseTopQueriesInner.new(
  query_id: null,
  query: null,
  calls: null,
  total_time_ms: null,
  min_time_ms: null,
  max_time_ms: null,
  mean_time_ms: null,
  stddev_time_ms: null,
  rows: null,
  shared_blocks_hit: null,
  shared_blocks_read: null,
  shared_blocks_dirtied: null,
  shared_blocks_written: null,
  local_blocks_hit: null,
  local_blocks_read: null,
  local_blocks_dirtied: null,
  local_blocks_written: null,
  temp_blocks_read: null,
  temp_blocks_written: null
)
```

