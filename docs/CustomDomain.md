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
  id: null,
  name: null,
  domain_type: null,
  public_suffix: null,
  redirect_for_name: null,
  verification_status: null,
  created_at: null,
  server: null
)
```

