# RenderAPI::Owner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **email** | **String** |  |  |
| **ip_allow_list** | [**Array&lt;CidrBlockAndDescription&gt;**](CidrBlockAndDescription.md) |  | [optional] |
| **two_factor_auth_enabled** | **Boolean** | Whether two-factor authentication is enabled for the owner. Only present if &#x60;type&#x60; is &#x60;user&#x60;. | [optional] |
| **type** | **String** |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Owner.new(
  id: nil,
  name: nil,
  email: nil,
  ip_allow_list: nil,
  two_factor_auth_enabled: nil,
  type: nil
)
```

