# RenderAPI::RetrieveBlueprint200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **owner_id** | **String** | ID of the workspace that owns this Blueprint. |  |
| **name** | **String** |  |  |
| **status** | **String** | A Blueprint has status &#x60;created&#x60; until its first Sync is approved. Free text: see Scripts/blueprint-quirks.py. |  |
| **auto_sync** | **Boolean** | Configuration value that controls whether or not this blueprint will be re-synced on each git push to the configured branch. Even when true, autoSync will not apply when the blueprint has the Created status, which indicates its first sync has not yet been approved. Other conditions, such as a locked workspace, can also prevent automatic syncing even when this is true.  |  |
| **repo** | **String** |  |  |
| **branch** | **String** |  |  |
| **path** | **String** | Path to the Blueprint file in the repository |  |
| **last_sync** | **Time** |  | [optional] |
| **resources** | [**Array&lt;RetrieveBlueprint200ResponseResourcesInner&gt;**](RetrieveBlueprint200ResponseResourcesInner.md) |  |  |

## Example

```ruby
require 'render_api'

instance = RenderAPI::RetrieveBlueprint200Response.new(
  id: exs-cph1rs3idesc73a2b2mg,
  owner_id: null,
  name: null,
  status: null,
  auto_sync: null,
  repo: null,
  branch: null,
  path: render.yaml,
  last_sync: null,
  resources: null
)
```

