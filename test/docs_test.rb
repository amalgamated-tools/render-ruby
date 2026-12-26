# frozen_string_literal: true

# Checks that the Ruby examples in the generated docs are valid. See Scripts/fix-doc-examples.rb.

require 'minitest/autorun'
require 'render_api'

class DocsTest < Minitest::Test
  EXAMPLES = Dir[File.expand_path('../docs/*.md', __dir__)].sort.flat_map do |path|
    File.read(path, encoding: 'UTF-8').scan(/^```ruby\n(.*?)^```$/m).map { |(code)| [File.basename(path), code] }
  end

  def test_every_example_parses
    refute_empty EXAMPLES
    errors = EXAMPLES.filter_map do |page, code|
      RubyVM::InstructionSequence.compile(code)
      nil
    rescue SyntaxError => e
      "#{page}: #{e.message}"
    end
    assert_empty errors
  end

  # Properties with no example are nil, which a model rejects if the property is required.
  def test_every_model_example_runs
    models = EXAMPLES.select { |_, code| code.include?("\ninstance = ") }
    refute_empty models
    errors = models.filter_map do |page, code|
      eval(code, Object.new.instance_eval { binding })
      nil
    rescue StandardError, SyntaxError => e
      "#{page}: #{e.class}: #{e.message}" unless e.is_a?(ArgumentError) && e.message.end_with?('cannot be nil')
    end
    assert_empty errors
  end
end
