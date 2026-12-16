# RenderAPI::CreateSandboxGroupCredentialRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The case-sensitive ID you assign to the credential, unique within its sandbox group. Use only letters, numbers, periods, underscores, tildes, and hyphens. The names &#x60;.&#x60; and &#x60;..&#x60; and IDs starting with &#x60;rnd-&#x60; are reserved.  |  |
| **domain** | **String** | The destination hostname to match for credential injection. Must be a public DNS hostname. Render normalizes it to lowercase and matches it exactly. IP addresses, ports, wildcards, and local or internal hostnames are not supported.  |  |
| **value** | **String** | The secret value to store, up to 5 KiB (5120 UTF-8 bytes). |  |
| **enabled** | **Boolean** | Whether this credential is enabled for injection. Defaults to &#x60;true&#x60;. | [optional][default to true] |
| **methods** | **Array&lt;String&gt;** | The HTTP methods to match for credential injection. Supported methods are GET, HEAD, POST, PUT, PATCH, DELETE, and OPTIONS, normalized to uppercase. Omit or provide an empty list to match any method.  | [optional] |
| **paths** | **Array&lt;String&gt;** | The request path patterns to match for credential injection. Each pattern must match the entire absolute path. Use &#x60;*&#x60; for one nonempty path segment or &#x60;**&#x60; for one or more segments. Wildcards must occupy whole segments. For example, &#x60;/a/*&#x60; matches &#x60;/a/b&#x60;, and &#x60;/a/**&#x60; also matches &#x60;/a/b/c&#x60;. Neither matches &#x60;/a&#x60;. Patterns do not support query strings, fragments, or escaping. Request query strings do not affect matching. Omit or provide an empty list to match any path.  | [optional] |
| **injection** | [**ListSandboxGroupCredentials200ResponseInnerInjection**](ListSandboxGroupCredentials200ResponseInnerInjection.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateSandboxGroupCredentialRequest.new(
  id: my-inference-key,
  domain: null,
  value: null,
  enabled: null,
  methods: null,
  paths: null,
  injection: null
)
```

