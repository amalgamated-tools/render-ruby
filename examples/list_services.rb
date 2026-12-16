# frozen_string_literal: true

# Prints every service in the workspaces the API key can see, one page at a time. Read-only.
#
#   RENDER_API_KEY=rnd_… bundle exec ruby examples/list_services.rb

require 'render_api'

client = RenderAPI.client(api_key: ENV.fetch('RENDER_API_KEY'))
services = RenderAPI::ServicesApi.new(client)

cursor = nil
loop do
  opts = { limit: 100 }
  opts[:cursor] = cursor if cursor
  page = services.list_services(opts)
  break if page.empty?

  page.each { |entry| puts "#{entry.service.id}  #{entry.service.name}" }
  cursor = page.last.cursor
end
