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
  build_command: null,
  start_command: null,
  pre_deploy_command: null
)
```

