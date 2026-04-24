require_relative 'boot'

require 'rails'
require 'active_model/railtie'
require 'active_record/railtie'
require 'active_job/railtie'
require 'action_controller/railtie'

Bundler.require(*Rails.groups)

module EmpleadosGraphqlApi
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true
    config.i18n.default_locale = :es
  end
end
