# RenderAPI::Image

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** | The ID of the owner for this image. This should match the owner of the service as well as the owner of any specified registry credential. |  |
| **registry_credential_id** | **String** | Optional reference to the registry credential passed to the image repository to retrieve this image. | [optional] |
| **image_path** | **String** | Path to the image used for this server (e.g docker.io/library/nginx:latest). |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Image.new(
  owner_id: null,
  registry_credential_id: null,
  image_path: null
)
```

