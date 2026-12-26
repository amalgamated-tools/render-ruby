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
  id: nil,
  build_source_id: nil,
  auto_deploy: nil,
  auto_deploy_trigger: nil,
  branch: nil,
  build_filter: nil,
  created_at: nil,
  dashboard_url: nil,
  environment_id: nil,
  image_path: nil,
  name: nil,
  notify_on_fail: nil,
  owner_id: nil,
  registry_credential: nil,
  repo: 'https://github.com/render-examples/flask-hello-world',
  root_dir: nil,
  slug: nil,
  suspended: nil,
  suspenders: nil,
  type: nil,
  updated_at: nil,
  service_details: nil
)
```

