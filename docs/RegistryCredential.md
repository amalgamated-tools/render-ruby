# RenderAPI::RegistryCredential

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Unique identifier for this credential |  |
| **name** | **String** | Descriptive name for this credential |  |
| **registry** | **String** | Free text: see Scripts/registry-ip-quirks.py. |  |
| **username** | **String** | The username associated with the credential |  |
| **updated_at** | **Time** | Last updated time for the credential |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RegistryCredential.new(
  id: null,
  name: null,
  registry: null,
  username: null,
  updated_at: null
)
```

