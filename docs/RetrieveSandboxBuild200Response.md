# RenderAPI::RetrieveSandboxBuild200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ID of the sandbox build. |  |
| **sandbox_group_id** | **String** | The ID of the sandbox group. |  |
| **name** | **String** | The name used to select this image when creating a sandbox. Multiple builds can share a name. |  |
| **source** | [**CreateSandboxBuild201ResponseSource**](CreateSandboxBuild201ResponseSource.md) |  |  |
| **source_digest** | **String** | The digest of the source image converted by this build. |  |
| **status** | **String** | The sandbox build&#39;s current status. Free text: see Scripts/sandbox-quirks.py. |  |
| **failure_reason** | **String** | A description of why the build failed. Null unless the status is &#x60;failed&#x60;. May include error text from the image registry. When displaying errors, use &#x60;failureCode&#x60; to select the main message and show this value as additional detail.  | [optional] |
| **failure_code** | **String** | A machine-readable reason the build failed. Null unless the status is &#x60;failed&#x60;. See &#x60;sandboxBuildFailureCode&#x60; for known codes. Treat unrecognized codes as &#x60;internal_error&#x60;.  | [optional] |
| **created_at** | **Time** | The timestamp when the sandbox build was created, in ISO 8601 format. |  |
| **finished_at** | **Time** | The timestamp when the build succeeded or failed, in ISO 8601 format. Null while the build is pending or running. | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveSandboxBuild200Response.new(
  id: 'sbb-cph1rs3idesc73a2b2mg',
  sandbox_group_id: 'sbg-cph1rs3idesc73a2b2mg',
  name: nil,
  source: nil,
  source_digest: 'sha256:c19d4a1...',
  status: nil,
  failure_reason: nil,
  failure_code: 'image_pull_failed',
  created_at: nil,
  finished_at: nil
)
```

