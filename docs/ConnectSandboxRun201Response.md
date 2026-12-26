# RenderAPI::ConnectSandboxRun201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **execution_id** | **String** | The ID of the sandbox execution. |  |
| **token** | **String** | A short-lived bearer token that authorizes only the requested operation on this sandbox. |  |
| **uri** | **String** | The URL to send the authorized command run or file transfer request to. |  |
| **method** | **String** | The HTTP method to use when sending the request to &#x60;uri&#x60;. A &#x60;session&#x60; is a WebSocket upgrade, so it is &#x60;GET&#x60;. |  |
| **expires_at** | **Time** | The timestamp when the token expires, in ISO 8601 format. Start the authorized operation before this time. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ConnectSandboxRun201Response.new(
  execution_id: 'exe-cph1rs3idesc73a2b2mg',
  token: nil,
  uri: 'https://sbx-abc123.oregon.sandbox.onrender.com/runs/stream',
  method: 'POST',
  expires_at: Time.parse('2026-07-10T12:00Z')
)
```

