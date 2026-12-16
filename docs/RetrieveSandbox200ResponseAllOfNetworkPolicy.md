# RenderAPI::RetrieveSandbox200ResponseAllOfNetworkPolicy

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | How Render handles outbound traffic from the sandbox. The &#x60;allow-list&#x60; policy requires &#x60;rules&#x60;. Free text: see Scripts/sandbox-quirks.py. |  |
| **default** | **String** | How Render handles outbound traffic from the sandbox. The &#x60;allow-list&#x60; policy requires &#x60;rules&#x60;. Free text: see Scripts/sandbox-quirks.py. | [optional] |
| **rules** | [**Array&lt;RetrieveSandbox200ResponseAllOfNetworkPolicyRulesInner&gt;**](RetrieveSandbox200ResponseAllOfNetworkPolicyRulesInner.md) | Destinations the sandbox may reach, present when &#x60;type&#x60; is &#x60;allow-list&#x60; and absent otherwise. Each domain may be listed once.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveSandbox200ResponseAllOfNetworkPolicy.new(
  type: null,
  default: null,
  rules: null
)
```

