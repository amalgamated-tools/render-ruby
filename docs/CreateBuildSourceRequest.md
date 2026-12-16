# RenderAPI::CreateBuildSourceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **owner_id** | **String** |  |  |
| **name** | **String** |  |  |
| **project_id** | **String** |  | [optional] |
| **git** | [**CreateBuildSourceRequestGit**](CreateBuildSourceRequestGit.md) |  | [optional] |
| **image** | [**CreateBuildSourceRequestImage**](CreateBuildSourceRequestImage.md) |  | [optional] |
| **service_ids** | **Array&lt;String&gt;** |  | [optional] |
| **env_vars** | [**Array&lt;UpdateEnvVarsForServiceRequestInner&gt;**](UpdateEnvVarsForServiceRequestInner.md) |  | [optional] |
| **secret_files** | [**Array&lt;UpdateSecretFilesForServiceRequestInner&gt;**](UpdateSecretFilesForServiceRequestInner.md) | Secret files for the build source&#39;s build. Only valid for &#x60;git&#x60; sources.  | [optional] |
| **env_group_ids** | **Array&lt;String&gt;** | IDs of env groups to link to the build source. Only valid for &#x60;git&#x60; sources; env groups must belong to the same workspace and must not be scoped to an environment.  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::CreateBuildSourceRequest.new(
  owner_id: null,
  name: null,
  project_id: null,
  git: null,
  image: null,
  service_ids: null,
  env_vars: null,
  secret_files: null,
  env_group_ids: null
)
```

