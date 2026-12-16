# RenderAPI::RetrieveBlueprint200ResponseResourcesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **type** | **String** | type of the resource (ex. web_service or postgres) Free text: see Scripts/blueprint-quirks.py. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveBlueprint200ResponseResourcesInner.new(
  id: null,
  name: null,
  type: null
)
```

