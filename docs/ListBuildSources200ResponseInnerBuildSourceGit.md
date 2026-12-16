# RenderAPI::ListBuildSources200ResponseInnerBuildSourceGit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **branch** | **String** |  | [optional] |
| **build_command** | **String** |  | [optional] |
| **build_filter** | [**ListBuildSources200ResponseInnerBuildSourceGitBuildFilter**](ListBuildSources200ResponseInnerBuildSourceGitBuildFilter.md) |  | [optional] |
| **docker_context** | **String** | Directory passed to &#x60;docker build&#x60; as the build context, relative to the repository root. Only valid for the &#x60;docker&#x60; runtime. Defaults to \&quot;.\&quot;.  | [optional] |
| **dockerfile_path** | **String** |  | [optional] |
| **runtime** | **String** | Free text: see Scripts/build-source-quirks.py. |  |
| **registry_credential_id** | **String** |  | [optional] |
| **region** | **String** | Free text: see Scripts/build-source-quirks.py. | [optional] |
| **repo_url** | **String** |  | [optional] |
| **root_dir** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ListBuildSources200ResponseInnerBuildSourceGit.new(
  branch: null,
  build_command: null,
  build_filter: null,
  docker_context: null,
  dockerfile_path: null,
  runtime: null,
  registry_credential_id: null,
  region: null,
  repo_url: null,
  root_dir: null
)
```

