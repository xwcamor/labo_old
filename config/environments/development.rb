require "active_support/core_ext/integer/time"

Rails.application.configure do
  # config.after_initialize do
  #   Bullet.enable        = true
  #   Bullet.alert         = true
  #   Bullet.bullet_logger = true
  #   Bullet.console       = true
  #   Bullet.rails_logger  = true
  #   Bullet.add_footer    = true
  # end

  #config.cache_store = ActiveSupport::Cache::MemoryStore.new(:expires_in => 5.minutes)
  #config.cache_store.logger = Logger.new("#{Rails.root}/log/#{ENV['RAILS_ENV']}_cache.log")
  #config.cache_store.logger.level = Logger::INFO

  # Settings specified here will take precedence over those in config/application.rb.

  # In the development environment your application's code is reloaded any time
  # it changes. This slows down response time but is perfect for development
  # since you don't have to restart the web server when you make code changes.
  config.cache_classes = false

  # CM2025 - tO NOT DISPLAY DB QUERYS
  config.active_record.logger = nil
  
  # CM2025 - tO NOT DISPLAY LOG QUERYS - GEM LOGRADE INSTALLED
  config.lograge.enabled = true

  config.log_formatter = ::Logger::Formatter.new
  config.log_tags = [ ->(request) { Time.now.strftime("%Y-%m-%d %H:%M:%S") }, :remote_ip, :method, :path ]


  
  # CM2022 - to allow zero on relationship belongs to
  config.active_record.belongs_to_required_by_default = false

  # Do not eager load code on boot.
  config.eager_load = false

  # CM2025 - Show full error reports.
  config.consider_all_requests_local = false  # mostrar ERRORES    false = no mostrar | true = mostrar errores
  config.action_dispatch.show_exceptions = true

 
  # Enable server timing
  config.server_timing = true

  # Enable/disable caching. By default caching is disabled.
  # Run rails dev:cache to toggle caching.
  # if Rails.root.join("tmp/caching-dev.txt").exist?
  #   config.action_controller.perform_caching = true
  #   config.action_controller.enable_fragment_cache_logging = true

  #   config.cache_store = :memory_store
  #   config.public_file_server.headers = {
  #     "Cache-Control" => "public, max-age=#{2.days.to_i}"
  #   }
  # else
     config.action_controller.perform_caching = true  # CM2022
    

  #   config.cache_store = :null_store
  # end

  # Store uploaded files on the local file system (see config/storage.yml for options).
  config.active_storage.service = :local

  # Don't care if the mailer can't send.
  config.action_mailer.raise_delivery_errors = false

  config.action_mailer.perform_caching = false

  # Print deprecation notices to the Rails logger.
  config.active_support.deprecation = :log

  # Raise exceptions for disallowed deprecations.
  config.active_support.disallowed_deprecation = :raise

  # Tell Active Support which deprecation messages to disallow.
  config.active_support.disallowed_deprecation_warnings = []

  # Raise an error on page load if there are pending migrations.
  config.active_record.migration_error = :page_load

  # Highlight code that triggered database queries in logs.
  config.active_record.verbose_query_logs = true

  # Suppress logger output for asset requests.
  config.assets.quiet = true

  # Disable Debug for render code on logs
  config.assets.debug = false
  
  # Disable hosts
  config.hosts.clear
  
  # Don't care if the mailer can't send.
  config.action_mailer.asset_host = ENV['APP_LOGIN_URL']
  config.action_mailer.raise_delivery_errors = true
  config.action_mailer.perform_caching = false
  config.action_mailer.delivery_method = :smtp
  config.action_mailer.smtp_settings = {
    address:        'smtp.gmail.com',
    port:           587,
    domain:         'gmail.com',
    user_name:       Rails.application.credentials.smtp[:email_user],
    password:        Rails.application.credentials.smtp[:email_password],
    authentication: 'plain',
    enable_starttls_auto: true
  }

  
  # Raises error for missing translations.
  # config.i18n.raise_on_missing_translations = true

  # Annotate rendered view with file names.
  # config.action_view.annotate_rendered_view_with_filenames = true

  # Uncomment if you wish to allow Action Cable access from any origin.
  # config.action_cable.disable_request_forgery_protection = true
end
