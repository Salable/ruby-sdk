# frozen_string_literal: true

require 'rake/testtask'

Rake::TestTask.new(:test) do |t|
  t.libs << 'lib' << 'tests'
  t.test_files = FileList['tests/**/*_test.rb']
  t.warning = false
  t.ruby_opts = ['-W0']
end

task default: :test
