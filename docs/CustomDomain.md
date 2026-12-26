# RenderAPI::CustomDomain

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **domain_type** | **String** |  |  |
| **public_suffix** | **String** |  |  |
| **redirect_for_name** | **String** |  |  |
| **verification_status** | **String** |  |  |
| **created_at** | **Time** |  |  |
| **server** | [**CustomDomainServer**](CustomDomainServer.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CustomDomain.new(
  id: nil,
  name: nil,
  domain_type: nil,
  public_suffix: nil,
  redirect_for_name: nil,
  verification_status: nil,
  created_at: nil,
  server: nil
)
```

