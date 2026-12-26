# RenderAPI::CreateSandboxGroup201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the sandbox group. |  |
| **owner_id** | **String** | The ID of the workspace this group belongs to. |  |
| **name** | **String** | The sandbox group&#39;s name. |  |
| **region** | **String** | The Render region where the group&#39;s sandboxes run. |  |
| **is_default** | **Boolean** | Whether this is the workspace&#39;s default sandbox group. Create requests that omit &#x60;sandboxGroupId&#x60; use this group. |  |
| **environment_id** | **String** | The ID of the environment that contains this group. Null if the group isn&#39;t in a project. To move a group, add it to or remove it from an environment with &#x60;/environments/{environmentId}/resources&#x60;. | [optional] |
| **concurrency_limit** | **Integer** | The maximum number of active sandboxes allowed in this group, capped by Render&#39;s limit for the workspace. |  |
| **created_at** | **Time** | The timestamp when the sandbox group was created, in ISO 8601 format. |  |
| **updated_at** | **Time** | The timestamp when the sandbox group was last updated, in ISO 8601 format. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandboxGroup201Response.new(
  id: 'sbg-cph1rs3idesc73a2b2mg',
  owner_id: 'tea-cph1rs3idesc73a2b2mg',
  name: 'Default',
  region: 'oregon',
  is_default: nil,
  environment_id: nil,
  concurrency_limit: nil,
  created_at: Time.parse('2026-07-02T18:30Z'),
  updated_at: Time.parse('2026-07-02T18:30Z')
)
```

