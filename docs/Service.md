# RenderAPI::Service

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **build_source_id** | **String** |  | [optional] |
| **auto_deploy** | [**AutoDeploy**](AutoDeploy.md) |  | [default to &#39;yes&#39;] |
| **auto_deploy_trigger** | **String** | Controls autodeploy behavior.  - &#x60;commit&#x60;: Deploy each time a commit is pushed to the service&#39;s linked branch. - &#x60;checksPass&#x60;: Deploy each time a commit is pushed to the linked branch, but only after the commit&#39;s CI checks pass. - &#x60;off&#x60;: Disable autodeploys.  | [optional] |
| **branch** | **String** |  | [optional] |
| **build_filter** | [**BuildFilter**](BuildFilter.md) |  | [optional] |
| **created_at** | **Time** |  |  |
| **dashboard_url** | **String** | The URL to view the service in the Render Dashboard |  |
| **environment_id** | **String** |  | [optional] |
| **image_path** | **String** |  | [optional] |
| **name** | **String** |  |  |
| **notify_on_fail** | [**NotifySetting**](NotifySetting.md) |  |  |
| **owner_id** | **String** |  |  |
| **registry_credential** | [**RegistryCredentialSummary**](RegistryCredentialSummary.md) |  | [optional] |
| **repo** | **String** |  | [optional] |
| **root_dir** | **String** |  |  |
| **slug** | **String** |  |  |
| **suspended** | **String** |  |  |
| **suspenders** | [**Array&lt;SuspenderType&gt;**](SuspenderType.md) |  |  |
| **type** | [**ServiceType**](ServiceType.md) |  |  |
| **updated_at** | **Time** |  |  |
| **service_details** | [**ServiceServiceDetails**](ServiceServiceDetails.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::Service.new(
  id: null,
  build_source_id: null,
  auto_deploy: null,
  auto_deploy_trigger: null,
  branch: null,
  build_filter: null,
  created_at: null,
  dashboard_url: null,
  environment_id: null,
  image_path: null,
  name: null,
  notify_on_fail: null,
  owner_id: null,
  registry_credential: null,
  repo: https://github.com/render-examples/flask-hello-world,
  root_dir: null,
  slug: null,
  suspended: null,
  suspenders: null,
  type: null,
  updated_at: null,
  service_details: null
)
```

