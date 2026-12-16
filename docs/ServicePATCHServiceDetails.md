# RenderAPI::ServicePATCHServiceDetails

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'render_api'

RenderAPI::ServicePATCHServiceDetails.openapi_one_of
# =>
# [
#   :'BackgroundWorkerDetailsPATCH',
#   :'CronJobDetailsPATCH',
#   :'PrivateServiceDetailsPATCH',
#   :'StaticSiteDetailsPATCH',
#   :'WebServiceDetailsPATCH'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'render_api'

RenderAPI::ServicePATCHServiceDetails.build(data)
# => #<BackgroundWorkerDetailsPATCH:0x00007fdd4aab02a0>

RenderAPI::ServicePATCHServiceDetails.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `BackgroundWorkerDetailsPATCH`
- `CronJobDetailsPATCH`
- `PrivateServiceDetailsPATCH`
- `StaticSiteDetailsPATCH`
- `WebServiceDetailsPATCH`
- `nil` (if no type matches)

