# RenderAPI::RetrieveSandbox200ResponseAllOfNetworkPolicyRulesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | The hostname this rule allows, up to 253 characters. Matching is exact: &#x60;foo.local&#x60; does not match &#x60;api.foo.local&#x60;. Use a separate rule or &#x60;*.foo.local&#x60; for subdomains. A wildcard is allowed only as the leftmost label.  |  |
| **protocol** | **String** | The protocol allowed for this destination. Defaults to &#x60;https&#x60;. The &#x60;allow-list&#x60; policy blocks outbound traffic that uses other protocols. Free text: see Scripts/sandbox-quirks.py. | [optional][default to &#39;https&#39;] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveSandbox200ResponseAllOfNetworkPolicyRulesInner.new(
  domain: '*.bar.local',
  protocol: nil
)
```

