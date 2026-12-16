# RenderAPI::ProjectPOSTInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The name of the project |  |
| **owner_id** | **String** | The ID of the owner that the project belongs to |  |
| **environments** | [**Array&lt;ProjectPOSTEnvironmentInput&gt;**](ProjectPOSTEnvironmentInput.md) | The environments to create when creating the project |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ProjectPOSTInput.new(
  name: null,
  owner_id: null,
  environments: null
)
```

