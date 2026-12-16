# RenderAPI::DeployImage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ref** | **String** | Image reference used when creating the deploy | [optional] |
| **sha** | **String** | SHA that the image reference was resolved to when creating the deploy | [optional] |
| **registry_credential** | **String** | Name of credential used to pull the image, if provided | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::DeployImage.new(
  ref: null,
  sha: null,
  registry_credential: null
)
```

