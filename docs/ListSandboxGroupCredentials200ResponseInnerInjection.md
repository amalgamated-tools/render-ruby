# RenderAPI::ListSandboxGroupCredentials200ResponseInnerInjection

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | How Render adds the credential to a matching request. For &#x60;basic&#x60;, the value after applying &#x60;template&#x60; must have the form &#x60;username:password&#x60;. Do not provide &#x60;name&#x60;.  |  |
| **name** | **String** | The header, cookie, or query parameter to set. Required for &#x60;header&#x60;, &#x60;cookie&#x60;, and &#x60;query&#x60;. Headers that control routing or connection behavior cannot be used.  | [optional] |
| **template** | **String** | A template containing 1–5 occurrences of &#x60;${SECRET}&#x60;, such as &#x60;Bearer ${SECRET}&#x60;. Render replaces each occurrence with the secret value. Omit to use the secret value without a template.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListSandboxGroupCredentials200ResponseInnerInjection.new(
  type: null,
  name: null,
  template: Bearer ${SECRET}
)
```

