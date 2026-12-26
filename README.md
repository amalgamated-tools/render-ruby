# render-ruby

A Ruby client for the [Render public API](https://api-docs.render.com).

> **Unofficial.** This project is not made, endorsed or supported by Render. For Render's official
> SDKs (currently TypeScript and Python), see [render-oss/sdk](https://github.com/render-oss/sdk).

The client is generated from Render's OpenAPI spec with
[openapi-generator](https://openapi-generator.tech)'s Ruby generator. Each group of operations is a
class such as `RenderAPI::ServicesApi`, and each schema is a model class under `RenderAPI`. A thin
hand-written layer, `RenderAPI.client`, sets up bearer-token auth.

## Requirements

- Ruby 3.2 or later

## Installation

The gem isn't on RubyGems yet. Depend on it from Git:

```ruby
# Gemfile
gem 'render_api', git: 'https://github.com/amalgamated-tools/render-ruby'
```

## Usage

```ruby
require 'render_api'

client = RenderAPI.client(api_key: ENV.fetch('RENDER_API_KEY'))

services = RenderAPI::ServicesApi.new(client).list_services(limit: 20)
services.each { |entry| puts entry.service.name }
```

Each call to `RenderAPI.client` gets its own configuration, so clients with different keys don't
share state. Pass `base_url:` to point a client somewhere other than `https://api.render.com/v1`.

A response with an error status raises `RenderAPI::ApiError`, with the status in `code` and the
raw body in `response_body`.

`docs/` has a page for every API class and model, generated with the client. `examples/list_services.rb`
walks every page of services. It's read-only:

```sh
RENDER_API_KEY=rnd_… bundle exec ruby examples/list_services.rb
```

## What to watch for

The client is generated from `openapi-ruby.json`, a variant of the spec that openapi-generator's
Ruby client can read. In it, the `input` field of task and flow runs is free-form, because the API
sends either an array or an object there. Check whether it's an `Array` or a `Hash` yourself.

See [render-openapi's README](https://github.com/amalgamated-tools/render-openapi#using-it) for
the other ways the patched spec differs from Render's.

## How the client is generated

Render's spec doesn't always match what the live API sends. The fixes live in
[render-openapi](https://github.com/amalgamated-tools/render-openapi), which patches the spec and
publishes it as dated releases shared by every SDK. This repo pins one release in
`render-openapi.version`. `Scripts/generate-api.sh` downloads that release's `openapi-ruby.json`
and generates `lib/` and `docs/` from it, with the generator image pinned in
`Scripts/GENERATOR_VERSION`. `Scripts/fix-doc-examples.rb` then rewrites the examples in `docs/` as
valid Ruby. The spec and the generated code are both committed, so an update
shows up as a reviewable diff. `lib/render_api/setup.rb` is the only hand-written file in `lib/`.

Regenerating needs Docker and Ruby:

```sh
Scripts/generate-api.sh               # pinned release
Scripts/generate-api.sh 2026.12.20    # a specific release; updates the pin
bundle exec rake test
```

CI runs the tests on Ruby 3.2, 3.3 and 3.4, and fails if `lib/` or `docs/` doesn't match what the
script generates. A scheduled workflow checks for a newer render-openapi release every day and, if
there is one, opens a pull request with the new operations listed and the test results.

## License

[MIT](LICENSE)
