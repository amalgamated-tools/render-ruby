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

