# RenderAPI::GetFlowRun200ResponseErrorDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **String** |  |  |
| **message** | **String** |  |  |
| **seq** | **Integer** |  | [optional] |
| **sub_key** | **String** |  | [optional] |
| **flow_attempt** | **Integer** |  | [optional] |
| **kind** | **String** |  | [optional] |
| **expected** | **String** |  | [optional] |
| **actual** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional] |
| **value** | **Integer** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::GetFlowRun200ResponseErrorDetails.new(
  code: nil,
  message: nil,
  seq: nil,
  sub_key: nil,
  flow_attempt: nil,
  kind: nil,
  expected: nil,
  actual: nil,
  limit: nil,
  value: nil
)
```

