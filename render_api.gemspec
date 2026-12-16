# frozen_string_literal: true

require_relative 'lib/render_api/version'

Gem::Specification.new do |s|
  s.name        = 'render_api'
  s.version     = RenderAPI::VERSION
  s.authors     = ['Patrick Veverka']
  s.summary     = 'Unofficial Ruby client for the Render public API'
  s.description = 'A Ruby client for the Render public API, generated from a patched copy of ' \
                  "Render's OpenAPI spec. Not made, endorsed or supported by Render."
  s.homepage    = 'https://github.com/amalgamated-tools/render-ruby'
  s.license     = 'MIT'
  s.required_ruby_version = '>= 3.2'
  s.metadata    = { 'source_code_uri' => s.homepage, 'rubygems_mfa_required' => 'true' }

  s.files         = Dir['lib/**/*.rb'] + %w[LICENSE README.md]
  s.require_paths = ['lib']

  s.add_dependency 'typhoeus', '~> 1.0', '>= 1.0.1'
end
