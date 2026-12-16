# RenderAPI::CreateSandboxRequestNetworkPolicy

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | How Render handles outbound traffic from the sandbox. The &#x60;allow-list&#x60; policy requires &#x60;rules&#x60;. | [optional] |
| **default** | **String** | How Render handles outbound traffic from the sandbox. The &#x60;allow-list&#x60; policy requires &#x60;rules&#x60;. | [optional] |
| **rules** | [**Array&lt;CreateSandboxRequestNetworkPolicyRulesInner&gt;**](CreateSandboxRequestNetworkPolicyRulesInner.md) | Destinations the sandbox may reach, required when the policy is &#x60;allow-list&#x60; and rejected otherwise. Each domain may be listed once.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandboxRequestNetworkPolicy.new(
  type: null,
  default: null,
  rules: null
)
```

