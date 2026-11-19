#!/usr/bin/env ruby
# frozen_string_literal: true

# semantic-release reports 1.0.0-beta.1. RubyGems treats a hyphen as
# 1.0.0.pre.beta.1, so the gem version uses a dot: 1.0.0.beta.1.
# The GitHub tag stays v1.0.0-beta.1.
def rubygems_version(version)
  raise "invalid version #{version.inspect}" unless version.match?(/\A\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?\z/)

  version.sub(/\A(\d+\.\d+\.\d+)-([0-9A-Za-z.]+)\z/, '\1.\2')
end

version = rubygems_version(ARGV.fetch(0))
path = File.expand_path('../salable-sdk.gemspec', __dir__)
text = File.read(path)
updated = text.sub(/spec\.version\s*=\s*'[^']+'/, "spec.version       = '#{version}'")
raise "version assignment not found in #{path}" if updated == text

File.write(path, updated)

lock_path = File.expand_path('../Gemfile.lock', __dir__)
lock = File.read(lock_path)
lock_updated = lock.gsub(/^( *)salable-sdk \([^)]+\)/, "\\1salable-sdk (#{version})")
raise "salable-sdk version not found in #{lock_path}" if lock_updated == lock

File.write(lock_path, lock_updated)
