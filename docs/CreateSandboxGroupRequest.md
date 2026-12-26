# RenderAPI::CreateSandboxGroupRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace to create the sandbox group in. |  |
| **name** | **String** | The sandbox group&#39;s name. Must be unique within the workspace. |  |
| **region** | **String** | The Render region where the group&#39;s sandboxes run. Defaults to &#x60;oregon&#x60;. | [optional][default to &#39;oregon&#39;] |
| **environment_id** | **String** | The ID of an environment in the workspace to create the group in. If you omit it, the group isn&#39;t in a project. Creating a group in a protected environment requires an admin. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandboxGroupRequest.new(
  owner_id: 'tea-cph1rs3idesc73a2b2mg',
  name: 'CI agents',
  region: 'oregon',
  environment_id: 'evm-cph1rs3idesc73a2b2mg'
)
```

