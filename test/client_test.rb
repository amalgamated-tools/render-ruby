# frozen_string_literal: true

# Checks the hand-written client setup and a few of render-openapi's patches against Typhoeus
# stubs. No network access to Render.

require 'json'
require 'minitest/autorun'
require 'render_api'

Typhoeus::Config.block_connection = true

class ClientTest < Minitest::Test
  BASE = 'http://render.test/v1'

  def setup
    @client = RenderAPI.client(api_key: 'rnd_test', base_url: 'http://render.test/v1')
  end

  def teardown
    Typhoeus::Expectation.clear
  end

  def stub(path, status: 200, body: '[]', &check)
    Typhoeus.stub(%r{\A#{Regexp.escape(BASE + path)}(\?|\z)}) do |request|
      check&.call(request)
      Typhoeus::Response.new(code: status, body: body,
                             headers: { 'Content-Type' => 'application/json' })
    end
  end

  def test_sends_the_api_key_and_decodes_a_list
    seen = nil
    stub('/services') { |request| seen = request }

    services = RenderAPI::ServicesApi.new(@client).list_services(limit: 1)

    assert_equal [], services
    assert_equal 'Bearer rnd_test', seen.options[:headers]['Authorization']
    assert_includes seen.url, 'limit=1'
  end

  def test_each_client_has_its_own_configuration
    other = RenderAPI.client(api_key: 'rnd_other')

    refute_same @client.config, other.config
    refute_same RenderAPI::Configuration.default, other.config
    assert_equal 'https://api.render.com/v1', other.config.base_url
    assert_nil RenderAPI::Configuration.default.access_token
  end

  def test_base_url_keeps_a_non_default_port
    client = RenderAPI.client(api_key: 'rnd_test', base_url: 'http://localhost:8080/v1')

    assert_equal 'http://localhost:8080/v1', client.config.base_url
  end

  def test_rejects_an_api_key_that_cannot_be_a_header
    assert_raises(ArgumentError) { RenderAPI.client(api_key: "bad\nkey") }
    assert_raises(ArgumentError) { RenderAPI.client(api_key: '') }
  end

  def test_null_workflow_list_decodes
    # render-openapi marks GET /workflows nullable: the API returns `null` for an empty workspace.
    stub('/workflows', body: 'null')

    assert_nil RenderAPI::WorkflowsApi.new(@client).list_workflows
  end

  def test_declared_errors_raise_with_the_status_and_body
    stub('/services/srv-missing', status: 404, body: '{"id":"not-found","message":"not found"}')

    error = assert_raises(RenderAPI::ApiError) do
      RenderAPI::ServicesApi.new(@client).retrieve_service('srv-missing')
    end
    assert_equal 404, error.code
    assert_equal 'not found', JSON.parse(error.response_body)['message']
  end

  # render-openapi's ruby-spec.py replaces the oneOf on `input`, which made the client reject both
  # of the forms the API sends: a list of arguments and an object of named ones.
  RUNS = {
    'task run' => [:get_task_run, RenderAPI::WorkflowTasksApi, '/task-runs/trn-1',
                   { id: 'trn-1', taskId: 'tsk-1', status: 'completed', parentTaskRunId: '',
                     rootTaskRunId: 'trn-1', retries: 0, attempts: [] }],
    'flow run' => [:get_flow_run, RenderAPI::WorkflowFlowsApi, '/flow-runs/frn-1',
                   { id: 'frn-1', flowId: 'flw-1', status: 'succeeded', results: [], attempts: [] }]
  }.freeze

  RUNS.each do |name, (method, api, path, fields)|
    [[7], { 'n' => 7 }].each do |input|
      define_method("test_#{name.tr(' ', '_')}_input_#{input.class.name.downcase}_decodes") do
        stub(path, body: JSON.generate(fields.merge(input: input)))

        run = api.new(@client).public_send(method, path.split('/').last)

        assert_equal input, JSON.parse(JSON.generate(run.input))
      end
    end
  end

  def test_task_run_results_may_be_null
    # render-openapi marks top-level `results` nullable: a running task has none yet.
    fields = RUNS['task run'].last.merge(status: 'running', input: [], results: nil)
    stub('/task-runs/trn-1', body: JSON.generate(fields))

    run = RenderAPI::WorkflowTasksApi.new(@client).get_task_run('trn-1')

    assert_nil run.results
  end
end
