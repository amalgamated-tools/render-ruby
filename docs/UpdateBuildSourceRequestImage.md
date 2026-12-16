# RenderAPI::UpdateBuildSourceRequestImage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **image_url** | **String** |  | [optional] |
| **registry_credential_id** | **String** | Optional reference to the registry credential passed to the image repository to retrieve this image. Omit the field to leave the stored credential unchanged; send an empty string to clear it.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateBuildSourceRequestImage.new(
  image_url: null,
  registry_credential_id: null
)
```

