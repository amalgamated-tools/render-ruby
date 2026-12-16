# RenderAPI::UpdateSandboxGroupCredentialRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **value** | **String** | The replacement secret value, up to 5 KiB (5120 UTF-8 bytes). Requires an admin. Omit to preserve the current value. | [optional] |
| **domain** | **String** | The destination hostname to match for credential injection. Must be a public DNS hostname. Render normalizes it to lowercase and matches it exactly. IP addresses, ports, wildcards, and local or internal hostnames are not supported. Omit to preserve the current hostname.  | [optional] |
| **enabled** | **Boolean** | Whether this credential is enabled for injection. Omit to preserve the current setting. | [optional] |
| **methods** | **Array&lt;String&gt;** | The HTTP methods to match for credential injection. Supported methods are GET, HEAD, POST, PUT, PATCH, DELETE, and OPTIONS, normalized to uppercase. An empty list matches any method. Omit to preserve the current filter.  | [optional] |
| **paths** | **Array&lt;String&gt;** | The request path patterns to match for credential injection. Each pattern must match the entire absolute path. Use &#x60;*&#x60; for one nonempty path segment or &#x60;**&#x60; for one or more segments. Wildcards must occupy whole segments. For example, &#x60;/a/*&#x60; matches &#x60;/a/b&#x60;, and &#x60;/a/**&#x60; also matches &#x60;/a/b/c&#x60;. Neither matches &#x60;/a&#x60;. Patterns do not support query strings, fragments, or escaping. Request query strings do not affect matching. An empty list matches any path. Omit to preserve the current filter.  | [optional] |
| **injection** | [**ListSandboxGroupCredentials200ResponseInnerInjection**](ListSandboxGroupCredentials200ResponseInnerInjection.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateSandboxGroupCredentialRequest.new(
  value: null,
  domain: null,
  enabled: null,
  methods: null,
  paths: null,
  injection: null
)
```

