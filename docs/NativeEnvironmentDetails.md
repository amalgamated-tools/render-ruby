# RenderAPI::NativeEnvironmentDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build_command** | **String** |  |  |
| **start_command** | **String** |  |  |
| **pre_deploy_command** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::NativeEnvironmentDetails.new(
  build_command: nil,
  start_command: nil,
  pre_deploy_command: nil
)
```

