# RenderAPI::ServiceServiceDetails

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'render_api'

RenderAPI::ServiceServiceDetails.openapi_one_of
# =>
# [
#   :'BackgroundWorkerDetails',
#   :'CronJobDetails',
#   :'PrivateServiceDetails',
#   :'StaticSiteDetails',
#   :'WebServiceDetails'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'render_api'

RenderAPI::ServiceServiceDetails.build(data)
# => #<BackgroundWorkerDetails:0x00007fdd4aab02a0>

RenderAPI::ServiceServiceDetails.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `BackgroundWorkerDetails`
- `CronJobDetails`
- `PrivateServiceDetails`
- `StaticSiteDetails`
- `WebServiceDetails`
- `nil` (if no type matches)

