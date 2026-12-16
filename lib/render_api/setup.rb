# frozen_string_literal: true

# Hand-written; not touched by Scripts/generate-api.sh.

require 'uri'

module RenderAPI
  # Returns an ApiClient that sends +api_key+ as a bearer token. Each call gets its own
  # Configuration, so two clients with different keys don't share state, and the generated
  # Configuration.default is left alone.
  #
  # +base_url+ overrides https://api.render.com/v1, for example to point at a local stub server.
  #
  #   client = RenderAPI.client(api_key: ENV.fetch('RENDER_API_KEY'))
  #   RenderAPI::ServicesApi.new(client).list_services(limit: 20)
  def self.client(api_key:, base_url: nil)
    raise ArgumentError, 'api_key must not be empty' if api_key.to_s.empty?
    raise ArgumentError, 'api_key must not contain line breaks' if api_key.match?(/[\r\n]/)

    config = Configuration.new
    config.access_token = api_key
    if base_url
      uri = URI.parse(base_url)
      config.scheme = uri.scheme
      config.host = uri.port == uri.default_port ? uri.host : "#{uri.host}:#{uri.port}"
      config.base_path = uri.path
    end
    ApiClient.new(config)
  end
end
