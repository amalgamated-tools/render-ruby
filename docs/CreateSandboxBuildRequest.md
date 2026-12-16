# RenderAPI::CreateSandboxBuildRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The name used to select this image when creating a sandbox, between 1 and 255 characters. Can&#39;t start with &#x60;sbb-&#x60;, the prefix reserved for build IDs. Multiple builds can share a name. |  |
| **source_image** | **String** | The container image to convert, specified by tag or digest. |  |
| **registry_credential** | [**CreateSandboxBuildRequestRegistryCredential**](CreateSandboxBuildRequestRegistryCredential.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandboxBuildRequest.new(
  name: null,
  source_image: python:3.13,
  registry_credential: null
)
```

