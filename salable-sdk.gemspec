# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = 'salable-sdk'
  spec.version       = '1.0.0.beta.6'
  spec.authors       = ['Salable']
  spec.summary       = 'Official Ruby SDK for the Salable API'
  spec.description   = 'Official Ruby SDK for the Salable API.'
  spec.homepage      = 'https://github.com/Salable/ruby-sdk'
  spec.license       = 'Apache-2.0'
  spec.required_ruby_version = '>= 3.3.0'

  spec.metadata = {
    'bug_tracker_uri' => 'https://github.com/Salable/ruby-sdk/issues',
    'changelog_uri' => 'https://github.com/Salable/ruby-sdk/blob/main/CHANGELOG.md',
    'homepage_uri' => 'https://github.com/Salable/ruby-sdk',
    'allowed_push_host' => 'https://rubygems.org',
    'source_code_uri' => 'https://github.com/Salable/ruby-sdk',
    'rubygems_mfa_required' => 'true'
  }

  spec.files = Dir['lib/**/*', 'LICENSE', 'README.md', 'CHANGELOG.md']
  spec.require_paths = ['lib']

  spec.add_dependency 'faraday', '~> 2.7', '>= 2.7.2'
  spec.add_dependency 'microsoft_kiota_abstractions', '~> 0.25.1'
  spec.add_dependency 'microsoft_kiota_faraday', '~> 0.25.1'
  spec.add_dependency 'microsoft_kiota_serialization_form', '~> 0.25.1'
  spec.add_dependency 'microsoft_kiota_serialization_json', '~> 0.25.1'
  spec.add_dependency 'microsoft_kiota_serialization_multipart', '~> 0.25.1'
  spec.add_dependency 'microsoft_kiota_serialization_text', '~> 0.25.1'
end
