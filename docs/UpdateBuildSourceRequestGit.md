# RenderAPI::UpdateBuildSourceRequestGit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **branch** | **String** |  | [optional] |
| **build_command** | **String** |  | [optional] |
| **build_filter** | [**ListBuildSources200ResponseInnerBuildSourceGitBuildFilter**](ListBuildSources200ResponseInnerBuildSourceGitBuildFilter.md) |  | [optional] |
| **docker_context** | **String** | Directory passed to &#x60;docker build&#x60; as the build context, relative to the repository root. Only valid for the &#x60;docker&#x60; runtime.  | [optional] |
| **dockerfile_path** | **String** |  | [optional] |
| **runtime** | **String** | Build runtime for the build source. Static sites are not supported for build sources.  | [optional] |
| **registry_credential_id** | **String** | Optional reference to the registry credential for this build. Omit the field to leave the stored credential unchanged; send an empty string to clear it.  | [optional] |
| **region** | **String** | Region for the build. Honored only when this PATCH performs an image→build transition; rejected on a pure build patch (the cluster is pinned for an existing build), and must match the prior build region when switching back to build after time as an external image. Defaults to \&quot;oregon\&quot; for first-time builds.  | [optional] |
| **repo_url** | **String** |  | [optional] |
| **root_dir** | **String** |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::UpdateBuildSourceRequestGit.new(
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

