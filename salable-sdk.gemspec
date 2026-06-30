Gem::Specification.new do |spec|
  spec.name          = 'salable-sdk'
  spec.version       = '0.1.0'
  spec.authors       = ['Salable']
  spec.summary       = 'Official Ruby SDK for the Salable API'
  spec.homepage      = 'https://github.com/Salable/ruby-sdk'
  spec.license       = 'Apache-2.0'
  spec.required_ruby_version = '>= 3.0'

  spec.files         = Dir['lib/**/*', 'LICENSE', 'README.md']
  spec.require_paths = ['lib']

  spec.add_dependency 'microsoft-kiota-abstractions', '~> 0.9'
  spec.add_dependency 'microsoft-kiota-faraday', '~> 0.9'
  spec.add_dependency 'microsoft-kiota-serialization-json', '~> 0.9'
  spec.add_dependency 'microsoft-kiota-serialization-text', '~> 0.9'
  spec.add_dependency 'microsoft-kiota-serialization-form', '~> 0.9'
  spec.add_dependency 'microsoft-kiota-serialization-multipart', '~> 0.9'
end
