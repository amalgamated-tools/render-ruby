# RenderAPI::ServicePOST

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | [**ServiceType**](ServiceType.md) |  |  |
| **name** | **String** | The service&#39;s name. Must be unique within the workspace. |  |
| **owner_id** | **String** | The ID of the workspace the service belongs to. Obtain your workspace&#39;s ID from its Settings page in the Render Dashboard. |  |
| **repo** | **String** | The service&#39;s repository URL. Do not specify a branch in this string (use the &#x60;branch&#x60; parameter instead). | [optional] |
| **auto_deploy** | [**AutoDeploy**](AutoDeploy.md) |  | [optional][default to &#39;yes&#39;] |
| **auto_deploy_trigger** | **String** | Controls autodeploy behavior.  - &#x60;commit&#x60;: Deploy each time a commit is pushed to the service&#39;s linked branch. - &#x60;checksPass&#x60;: Deploy each time a commit is pushed to the linked branch, but only after the commit&#39;s CI checks pass. - &#x60;off&#x60;: Disable autodeploys.  | [optional] |
| **branch** | **String** | The repo branch to pull, build, and deploy. If omitted, uses the repository&#39;s default branch. | [optional] |
| **image** | [**Image**](Image.md) |  | [optional] |
| **build_filter** | [**BuildFilter**](BuildFilter.md) |  | [optional] |
| **root_dir** | **String** |  | [optional] |
| **env_vars** | [**Array&lt;UpdateEnvVarsForServiceRequestInner&gt;**](UpdateEnvVarsForServiceRequestInner.md) |  | [optional] |
| **secret_files** | [**Array&lt;UpdateSecretFilesForServiceRequestInner&gt;**](UpdateSecretFilesForServiceRequestInner.md) |  | [optional] |
| **environment_id** | **String** | The ID of the environment the service belongs to, if any. Obtain an environment&#39;s ID from its Settings page in the Render Dashboard. | [optional] |
| **service_details** | [**ServicePOSTServiceDetails**](ServicePOSTServiceDetails.md) |  | [optional] |

## Example

```ruby
require 'render_api'

instance = RenderAPI::ServicePOST.new(
  type: nil,
  name: nil,
  owner_id: nil,
  repo: 'https://github.com/render-examples/flask-hello-world',
  auto_deploy: nil,
  auto_deploy_trigger: nil,
  branch: nil,
  image: nil,
  build_filter: nil,
  root_dir: nil,
  env_vars: nil,
  secret_files: nil,
  environment_id: nil,
  service_details: nil
)
```

