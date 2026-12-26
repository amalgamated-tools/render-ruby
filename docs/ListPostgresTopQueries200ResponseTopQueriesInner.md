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
  query_id: nil,
  query: nil,
  calls: nil,
  total_time_ms: nil,
  min_time_ms: nil,
  max_time_ms: nil,
  mean_time_ms: nil,
  stddev_time_ms: nil,
  rows: nil,
  shared_blocks_hit: nil,
  shared_blocks_read: nil,
  shared_blocks_dirtied: nil,
  shared_blocks_written: nil,
  local_blocks_hit: nil,
  local_blocks_read: nil,
  local_blocks_dirtied: nil,
  local_blocks_written: nil,
  temp_blocks_read: nil,
  temp_blocks_written: nil
)
```

