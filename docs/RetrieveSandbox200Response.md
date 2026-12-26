# RenderAPI::RetrieveSandbox200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the sandbox. |  |
| **name** | **String** | The label set when the sandbox was created. | [optional] |
| **sandbox_group_id** | **String** | The ID of the sandbox group. | [optional] |
| **status** | **String** | The sandbox&#39;s current status. Free text: see Scripts/sandbox-quirks.py. |  |
| **plan** | [**CreateSandbox201ResponseAllOfPlan**](CreateSandbox201ResponseAllOfPlan.md) |  |  |
| **network_policy** | [**RetrieveSandbox200ResponseAllOfNetworkPolicy**](RetrieveSandbox200ResponseAllOfNetworkPolicy.md) |  |  |
| **region** | **String** | The Render region where the sandbox runs. |  |
| **timeout_seconds** | **Integer** | The maximum time the sandbox can run continuously, in seconds. The sandbox terminates when this time elapses. If the sandbox is suspended and later resumed, this timeout restarts. A value of 0 disables the runtime timeout.  |  |
| **idle_timeout_seconds** | **Integer** | The number of seconds of inactivity before Render suspends the sandbox. A value of 0 disables automatic idle suspension. |  |
| **created_at** | **Time** | The timestamp when the sandbox was created, in ISO 8601 format. |  |
| **terminated_at** | **Time** | The timestamp when the sandbox was terminated, in ISO 8601 format. Null if the sandbox has not been terminated. | [optional] |
| **exposed_ports** | [**Array&lt;CreateSandbox201ResponseAllOfExposedPortsInner&gt;**](CreateSandbox201ResponseAllOfExposedPortsInner.md) | The exposed ports and their URLs, present when the workspace can use sandbox ingress. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveSandbox200Response.new(
  id: 'sbx-1cd4gcph1rs3idesc73a2b2mg',
  name: nil,
  sandbox_group_id: 'sbg-cph1rs3idesc73a2b2mg',
  status: nil,
  plan: nil,
  network_policy: nil,
  region: 'oregon',
  timeout_seconds: 86400,
  idle_timeout_seconds: 900,
  created_at: Time.parse('2026-04-01T18:30Z'),
  terminated_at: nil,
  exposed_ports: nil
)
```

