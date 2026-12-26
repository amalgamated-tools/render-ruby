# RenderAPI::PreviewInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **image_path** | **String** | Must be either a full URL or the relative path to an image. If a relative path, Render uses the base service&#39;s image URL as its root. For example, if the base service&#39;s image URL is &#x60;docker.io/library/nginx:latest&#x60;, then valid values are: &#x60;docker.io/library/nginx:&lt;any tag or SHA&gt;&#x60;, &#x60;library/nginx:&lt;any tag or SHA&gt;&#x60;, or &#x60;nginx:&lt;any tag or SHA&gt;&#x60;. Note that the path must match (only the tag or SHA can vary). |  |
| **name** | **String** | A name for the service preview instance. If not specified, Render generates the name using the base service&#39;s name and the specified tag or SHA. | [optional] |
| **plan** | [**Plan**](Plan.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::PreviewInput.new(
  image_path: 'docker.io/library/nginx:latest',
  name: 'preview',
  plan: nil
)
```

