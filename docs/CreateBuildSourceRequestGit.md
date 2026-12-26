# RenderAPI::CreateBuildSourceRequestGit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **branch** | **String** |  | [optional] |
| **build_command** | **String** |  | [optional] |
| **build_filter** | [**ListBuildSources200ResponseInnerBuildSourceGitBuildFilter**](ListBuildSources200ResponseInnerBuildSourceGitBuildFilter.md) |  | [optional] |
| **docker_context** | **String** | Directory passed to &#x60;docker build&#x60; as the build context, relative to the repository root. Only valid for the &#x60;docker&#x60; runtime. Defaults to \&quot;.\&quot;.  | [optional] |
| **dockerfile_path** | **String** |  | [optional] |
| **runtime** | **String** | Build runtime for the build source. Static sites are not supported for build sources.  |  |
| **registry_credential_id** | **String** |  | [optional] |
| **region** | **String** | Defaults to \&quot;oregon\&quot; | [optional][default to &#39;oregon&#39;] |
| **repo_url** | **String** |  | [optional] |
| **root_dir** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateBuildSourceRequestGit.new(
  branch: nil,
  build_command: nil,
  build_filter: nil,
  docker_context: nil,
  dockerfile_path: nil,
  runtime: nil,
  registry_credential_id: nil,
  region: nil,
  repo_url: nil,
  root_dir: nil
)
```

