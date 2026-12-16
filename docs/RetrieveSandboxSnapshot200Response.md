# RenderAPI::RetrieveSandboxSnapshot200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the sandbox snapshot. |  |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **source_sandbox_id** | **String** | The ID of the sandbox. |  |
| **name** | **String** | A case-sensitive name for snapshots in a sandbox group, up to 64 characters. Must not start with &#x60;snp-&#x60;. Multiple snapshots can share a name. When creating a sandbox by snapshot name, Render uses the most recently created snapshot with that name that is &#x60;available&#x60; and unexpired.  | [optional] |
| **kind** | **String** | The state to capture. A &#x60;filesystem&#x60; snapshot captures the writable filesystem and can be restored to any plan. A &#x60;runtime&#x60; snapshot also captures memory and CPU state and must be restored to the source sandbox plan.  Free text: see Scripts/sandbox-quirks.py. |  |
| **status** | **String** | The snapshot&#39;s current status. Free text: see Scripts/sandbox-quirks.py. |  |
| **plan** | [**CreateSandboxSnapshot202ResponsePlan**](CreateSandboxSnapshot202ResponsePlan.md) |  |  |
| **requested_at** | **Time** | The timestamp when the snapshot was requested, in ISO 8601 format. |  |
| **captured_at** | **Time** | The timestamp when capture completed, in ISO 8601 format. Null until the snapshot is &#x60;available&#x60;. | [optional] |
| **expires_at** | **Time** | The timestamp after which the snapshot can no longer be retrieved or restored, in ISO 8601 format. Each time you create a sandbox from this snapshot, Render resets its expiration to &#x60;ttlSeconds&#x60; seconds after that use. For snapshots with no expiration (&#x60;ttlSeconds: 0&#x60;), this is &#x60;9999-12-31T23:59:59Z&#x60;.  |  |
| **ttl_seconds** | **Integer** | The snapshot&#39;s lifetime after its last use, in seconds. A value of 0 means the snapshot does not expire. If omitted, Render&#39;s default snapshot lifetime applies.  | [optional] |
| **size_bytes** | **Integer** | The size of the snapshot, in bytes. Null until the snapshot is &#x60;available&#x60;. | [optional] |
| **error** | **String** | The reason the snapshot failed. Null unless its status is &#x60;failed&#x60;. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveSandboxSnapshot200Response.new(
  id: snp-cph1rs3idesc73a2b2mg,
  sandbox_group_id: sbg-cph1rs3idesc73a2b2mg,
  source_sandbox_id: sbx-1cd4gcph1rs3idesc73a2b2mg,
  name: gold,
  kind: null,
  status: null,
  plan: null,
  requested_at: null,
  captured_at: null,
  expires_at: null,
  ttl_seconds: null,
  size_bytes: null,
  error: null
)
```

