# frozen_string_literal: true

# Official Ruby client for the Salable API.
module Salable
  # Production Salable API origin.
  DEFAULT_BASE_URL = 'https://salable.app'

  # Timeout, in seconds, applied when the caller does not pass an HTTP client.
  DEFAULT_TIMEOUT = 30

  # API version sent when the caller does not choose one. Moving this pin is a new release.
  PINNED_API_VERSION = 'v1'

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

require_relative 'salable/client'
