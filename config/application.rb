require_relative "boot"
require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"
Bundler.require(*Rails.groups)
module LocadoraRailsApi
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true
    config.generators.system_tests = nil
    config.generators do |g|
      g.test_framework :rspec, fixtures: true, view_specs: false, routing_specs: false, request_specs: true
      g.fixture_replacement :factory_bot, dir: "spec/factories"
    end
  end
end