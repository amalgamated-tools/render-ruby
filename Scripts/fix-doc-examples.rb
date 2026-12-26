# frozen_string_literal: true

# Rewrite the model examples in a generated gem's docs/ as valid Ruby.
#
# openapi-generator's model template prints each example value as it appears in the spec, HTML-escaped:
# strings and times have no quotes, and a property with no example is `null`. This turns each value
# into a Ruby literal, using the type in the page's Properties table.
#
# The template also calls `new` on anyOf models, which are modules without one. Those examples become
# `build(data)`, as on the generator's oneOf pages.
#
# Usage: ruby Scripts/fix-doc-examples.rb <gem-dir>   (run by Scripts/generate-api.sh)

require 'cgi'
require 'json'

def quote(string)
  "'#{string.gsub(/[\\']/) { |char| "\\#{char}" }}'"
end

# Written out rather than using #inspect, whose output for hashes depends on the Ruby version.
def literal(value)
  case value
  when nil then 'nil'
  when String then quote(value)
  when Array then "[#{value.map { |item| literal(item) }.join(', ')}]"
  when Hash then value.empty? ? '{}' : "{ #{value.map { |k, v| "#{quote(k)} => #{literal(v)}" }.join(', ')} }"
  else value.to_s
  end
end

def ruby_value(type, example)
  return 'nil' if example == 'null'

  case type
  when 'String' then quote(example)
  when 'Time' then "Time.parse(#{quote(example)})"
  else
    begin
      literal(JSON.parse(example))
    rescue JSON::ParserError
      quote(example)
    end
  end
end

gem_dir = ARGV.fetch(0)
any_of = Dir[File.join(gem_dir, 'lib/render_api/models/*.rb')].filter_map do |path|
  code = File.read(path, encoding: 'UTF-8')
  code[/^  module (\w+)$/, 1] if code.include?('def openapi_any_of')
end

Dir[File.join(gem_dir, 'docs/*.md')].each do |path|
  page = File.read(path, encoding: 'UTF-8')
  types = page.scan(/^\| \*\*(\w+)\*\* \| \[?\*\*(.+?)\*\*/).to_h
  fixed = page.sub(/^instance = (\S+)\.new\((?:\n.*?^)?\)$/m) do |example|
    model = Regexp.last_match(1)
    next "#{model}.build(data)" if any_of.include?(File.basename(path, '.md'))

    example.gsub(/^  (\w+): (.*?)(,?)$/) do
      name, value, comma = Regexp.last_match.captures
      "  #{name}: #{ruby_value(types[name], CGI.unescapeHTML(value))}#{comma}"
    end
  end
  File.write(path, fixed) unless fixed == page
end
