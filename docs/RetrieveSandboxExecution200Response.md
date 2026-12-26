# RenderAPI::RetrieveSandboxExecution200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the sandbox execution. |  |
| **sandbox_id** | **String** | The ID of the sandbox. |  |
| **type** | **String** | Whether the execution is a command run or a file transfer. Free text: see Scripts/sandbox-quirks.py. |  |
| **operation** | **String** | The command run or file transfer operation authorized by the connect token. Free text: see Scripts/sandbox-quirks.py. |  |
| **command** | **String** | The command run in the sandbox, or the target path for a file transfer. Command text may be redacted or truncated. Omitted if you do not have permission to view execution commands.  | [optional] |
| **user_id** | **String** | The ID of the user the execution token was created for. |  |
| **started_at** | **Time** | The timestamp when the execution token was created, in ISO 8601 format. |  |
| **stopped_at** | **Time** | The timestamp when the execution stopped, in ISO 8601 format. Omitted until a result is available. | [optional] |
| **exit_code** | **Integer** | The execution exit code. Omitted until a result is available. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveSandboxExecution200Response.new(
  id: 'exe-cph1rs3idesc73a2b2mg',
  sandbox_id: 'sbx-1cd4gcph1rs3idesc73a2b2mg',
  type: nil,
  operation: nil,
  command: nil,
  user_id: 'usr-cph1rs3idesc73a2b2mg',
  started_at: Time.parse('2026-08-01T10:00Z'),
  stopped_at: Time.parse('2026-08-01T10:05Z'),
  exit_code: 0
)
```

