# frozen_string_literal: true

require_relative 'lib/thanoscase/version'

Gem::Specification.new do |s|
  s.name        = 'thanoscase'
  s.version     = Thanoscase::VERSION
  s.summary     = 'Thanos gem'
  s.description = 'Randomly removes half the characters of a given string.'
  s.authors     = ['Nicolas Sebastian Vidal']
  s.email       = 'nicolas.s.vidal@gmail.com'
  s.homepage    = 'https://github.com/nisevi/thanoscase'
  s.license     = 'MIT'

  s.required_ruby_version = '>= 3.3'

  s.metadata = {
    'homepage_uri' => s.homepage,
    'source_code_uri' => s.homepage,
    'changelog_uri' => "#{s.homepage}/blob/master/CHANGELOG.md",
    'bug_tracker_uri' => "#{s.homepage}/issues",
    'rubygems_mfa_required' => 'true'
  }

  s.files = Dir['lib/**/*.rb', 'README.md', 'LICENSE', 'CHANGELOG.md']
  s.require_paths = ['lib']
end
