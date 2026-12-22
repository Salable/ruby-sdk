# frozen_string_literal: true

# Official Ruby client for the Salable API.
module Salable
  # Production Salable API origin.
  DEFAULT_BASE_URL = 'https://salable.app'

  # Timeout, in seconds, applied when the caller does not pass an HTTP client.
  DEFAULT_TIMEOUT = 30

  # Package version when installed from RubyGems, or 0.0.0 for a local checkout.
  def self.version
    spec = Gem.loaded_specs['salable-sdk']
    return '0.0.0' if spec.nil? || local_checkout?(spec.source)

    number = spec.version.to_s
    return '0.0.0' if number.empty?

    number.delete_prefix('v')
  end

  def self.local_checkout?(source)
    return true if defined?(Bundler::Source::Path) && source.is_a?(Bundler::Source::Path)
    return true if defined?(Bundler::Source::Git) && source.is_a?(Bundler::Source::Git)

    false
  end
  private_class_method :local_checkout?
end

require_relative 'salable/base_client'

# One client per API version in versions.json. scripts/generate.sh writes this file.
begin
  require_relative 'salable/sdk/versions'
rescue LoadError => e
  raise unless e.path.to_s.end_with?('salable/sdk/versions')

  raise LoadError, 'salable: the generated client is missing. Run ./scripts/generate.sh.'
end
