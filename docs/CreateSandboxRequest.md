# RenderAPI::CreateSandboxRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the workspace the sandbox belongs to. |  |
| **sandbox_group_id** | **String** | The ID of the sandbox group. | [optional] |
| **name** | **String** | A label for the sandbox, such as &#x60;my-agent&#x60;, up to 64 characters. Names do not have to be unique; use the sandbox ID to identify a specific sandbox. Must not start with &#x60;sbx-&#x60;.  | [optional] |
| **network_policy** | [**CreateSandboxRequestNetworkPolicy**](CreateSandboxRequestNetworkPolicy.md) |  | [optional] |
| **exposed_ports** | [**Array&lt;CreateSandboxRequestExposedPortsInner&gt;**](CreateSandboxRequestExposedPortsInner.md) | Ports exposed through public HTTP/WebSocket ingress, not arbitrary TCP forwarding. Each port may appear once, and at most 10 ports may be exposed.  | [optional] |
| **plan** | [**CreateSandboxRequestPlan**](CreateSandboxRequestPlan.md) |  | [optional] |
| **timeout_seconds** | **Integer** | The maximum time the sandbox can run continuously, in seconds. The sandbox terminates when this time elapses. If the sandbox is suspended and later resumed, this timeout restarts.  Use 0 to disable the runtime timeout. Positive values must be between 60 and 2592000 (30 days). Defaults to 86400, or to the source sandbox&#39;s runtime timeout when creating a sandbox from a snapshot.  | [optional] |
| **idle_timeout_seconds** | **Integer** | The number of seconds of inactivity before Render suspends the sandbox. Use 0 to disable automatic idle suspension. Positive values must be between 60 and 86400. Defaults to 900, or to the source sandbox&#39;s idle timeout when creating a sandbox from a snapshot.  | [optional] |
| **env** | **Hash&lt;String, String&gt;** | The environment variables to set when creating the sandbox. | [optional] |
| **snapshot_id** | **String** | The ID of the sandbox snapshot. | [optional] |
| **snapshot_name** | **String** | A case-sensitive name for snapshots in a sandbox group, up to 64 characters. Must not start with &#x60;snp-&#x60;. Multiple snapshots can share a name. When creating a sandbox by snapshot name, Render uses the most recently created snapshot with that name that is &#x60;available&#x60; and unexpired.  | [optional] |
| **build_id** | **String** | The ID of the sandbox build. | [optional] |
| **build_name** | **String** | The name of the build to create the sandbox from instead of the base image. Uses the newest successful build with this name in the sandbox group. Cannot be combined with &#x60;buildId&#x60;, &#x60;snapshotId&#x60;, or &#x60;snapshotName&#x60;.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandboxRequest.new(
  owner_id: null,
  sandbox_group_id: sbg-cph1rs3idesc73a2b2mg,
  name: null,
  network_policy: null,
  exposed_ports: null,
  plan: null,
  timeout_seconds: null,
  idle_timeout_seconds: null,
  env: null,
  snapshot_id: snp-cph1rs3idesc73a2b2mg,
  snapshot_name: gold,
  build_id: sbb-cph1rs3idesc73a2b2mg,
  build_name: null
)
```

