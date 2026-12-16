# RenderAPI::OutboundIps

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | &#x60;dedicated&#x60; if a dedicated IP set applies to the resource, &#x60;shared&#x60; if its traffic originates from the shared Render IPs for its region.  |  |
| **dedicated_ip_id** | **String** | The dedicated IP set the traffic originates from. Only present when &#x60;type&#x60; is &#x60;dedicated&#x60;. | [optional] |
| **ips** | **Array&lt;String&gt;** | The IP addresses the resource&#39;s outbound traffic originates from. |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::OutboundIps.new(
  type: null,
  dedicated_ip_id: egs-abc123,
  ips: null
)
```

