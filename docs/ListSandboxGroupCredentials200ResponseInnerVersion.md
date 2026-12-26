# RenderAPI::ListSandboxGroupCredentials200ResponseInnerVersion

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** | The ID of the credential version. Each new version receives a higher ID, including versions created by a restore. |  |
| **updated_at** | **Time** | The timestamp when this credential version was created, in ISO 8601 format. |  |
| **updated_by** | **String** | The ID of the authenticated identity that created this credential version. |  |
| **fingerprint** | **String** | A fingerprint of the routing settings, injection settings, and secret value. Matching fingerprints identify equivalent credential configurations within the same sandbox group. Fingerprints cannot be compared across groups.  |  |
| **restored_from_version_id** | **Integer** | The ID of the credential version restored to create this version. Omitted for versions created by a create or update request. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListSandboxGroupCredentials200ResponseInnerVersion.new(
  id: nil,
  updated_at: nil,
  updated_by: nil,
  fingerprint: nil,
  restored_from_version_id: nil
)
```

