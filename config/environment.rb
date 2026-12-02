require_relative "boot"
require "rails"
%w[active_model/railtie active_record/railtie action_controller/railtie action_view/railtie].each { |r| require r }
require_relative "application"
Rails.application.initialize!