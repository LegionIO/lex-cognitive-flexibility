# frozen_string_literal: true

require_relative 'lib/legion/extensions/cognitive_flexibility/version'

Gem::Specification.new do |spec|
  spec.name          = 'lex-cognitive-flexibility'
  spec.version       = Legion::Extensions::CognitiveFlexibility::VERSION
  spec.authors       = ['Esity']
  spec.email         = ['matthewdiverson@gmail.com']
  spec.summary       = 'LegionIO cognitive flexibility extension'
  spec.description   = 'Cognitive flexibility for LegionIO — switching between task sets, ' \
                       'mental rules, and strategies with perseveration detection'
  spec.homepage      = 'https://github.com/LegionIO/lex-cognitive-flexibility'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.4'
  spec.metadata['homepage_uri']          = spec.homepage
  spec.metadata['source_code_uri']       = spec.homepage
  spec.metadata['documentation_uri']     = "#{spec.homepage}/blob/master/README.md"
  spec.metadata['changelog_uri']         = "#{spec.homepage}/blob/master/CHANGELOG.md"
  spec.metadata['bug_tracker_uri']       = "#{spec.homepage}/issues"
  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.files         = Dir['lib/**/*', 'LICENSE', 'README.md']
  spec.require_paths = ['lib']
  spec.add_development_dependency 'legion-gaia'
end
