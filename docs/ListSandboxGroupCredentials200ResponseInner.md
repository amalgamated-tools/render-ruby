# RenderAPI::ListSandboxGroupCredentials200ResponseInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The case-sensitive ID you assign to the credential, unique within its sandbox group. Use only letters, numbers, periods, underscores, tildes, and hyphens. The names &#x60;.&#x60; and &#x60;..&#x60; and IDs starting with &#x60;rnd-&#x60; are reserved.  |  |
| **domain** | **String** | The destination hostname to match for credential injection. Must be a public DNS hostname. Render normalizes it to lowercase and matches it exactly. IP addresses, ports, wildcards, and local or internal hostnames are not supported.  |  |
| **version** | [**ListSandboxGroupCredentials200ResponseInnerVersion**](ListSandboxGroupCredentials200ResponseInnerVersion.md) |  | [optional] |
| **enabled** | **Boolean** | Whether this credential is enabled for injection. |  |
| **methods** | **Array&lt;String&gt;** | The HTTP methods to match for credential injection. Supported methods are GET, HEAD, POST, PUT, PATCH, DELETE, and OPTIONS, normalized to uppercase. An empty list matches any method.  |  |
| **paths** | **Array&lt;String&gt;** | The request path patterns to match for credential injection. Each pattern must match the entire absolute path. Use &#x60;*&#x60; for one nonempty path segment or &#x60;**&#x60; for one or more segments. Wildcards must occupy whole segments. For example, &#x60;/a/*&#x60; matches &#x60;/a/b&#x60;, and &#x60;/a/**&#x60; also matches &#x60;/a/b/c&#x60;. Neither matches &#x60;/a&#x60;. Patterns do not support query strings, fragments, or escaping. Request query strings do not affect matching. An empty list matches any path.  |  |
| **injection** | [**ListSandboxGroupCredentials200ResponseInnerInjection**](ListSandboxGroupCredentials200ResponseInnerInjection.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListSandboxGroupCredentials200ResponseInner.new(
  id: my-inference-key,
  domain: api.render.com,
  version: null,
  enabled: null,
  methods: null,
  paths: null,
  injection: null
)
```

