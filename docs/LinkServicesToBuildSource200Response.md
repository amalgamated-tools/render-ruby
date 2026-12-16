# RenderAPI::LinkServicesToBuildSource200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **build** | [**LinkServicesToBuildSource200ResponseBuild**](LinkServicesToBuildSource200ResponseBuild.md) |  | [optional] |
| **services** | [**Array&lt;LinkServicesToBuildSource200ResponseServicesInner&gt;**](LinkServicesToBuildSource200ResponseServicesInner.md) | One entry per requested service, in request order. A repeated ID has one entry.  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::LinkServicesToBuildSource200Response.new(
  build: null,
  services: null
)
```

