# frozen_string_literal: true

require_relative 'lib/nlp_tools_en/version'

Gem::Specification.new do |spec|
  spec.name          = 'nlp_tools_en'
  spec.version       = NlpToolsEn::VERSION
  spec.authors       = 'anantone'
  spec.email         = 'self@anantone.me'

  spec.summary       = 'Small NLP tools for English, installed together'
  spec.description   = 'Installs a tokenizer, a sentence splitter, a text normalizer, a stemmer, a ' \
                       'lemmatizer, a part-of-speech tagger, a stop word filter, a word counter, a ' \
                       'concordancer and two phonemizers for English, each a small gem of its own with its ' \
                       'command. This gem has no code of its own.'
  spec.homepage      = 'https://codeberg.org/anantone/nlp_tools_en'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.3'
  spec.metadata = {
    'source_code_uri' => 'https://codeberg.org/anantone/nlp_tools_en',
    'changelog_uri' => 'https://codeberg.org/anantone/nlp_tools_en/src/branch/main/CHANGELOG.md',
    'bug_tracker_uri' => 'https://codeberg.org/anantone/nlp_tools_en/issues',
    'rubygems_mfa_required' => 'true'
  }

  spec.files         = Dir['lib/**/*.rb', 'README.md', 'LICENSE', 'CHANGELOG.md', '.yardopts']
  spec.require_paths = ['lib']

  spec.add_dependency 'concordance', '~> 0.1'
  spec.add_dependency 'lemmatizer_en', '~> 0.1'
  spec.add_dependency 'phonemizer', '~> 1.1'
  spec.add_dependency 'phonemizer_ffi', '~> 1.1'
  spec.add_dependency 'sentences_en', '~> 0.1'
  spec.add_dependency 'stemmer_en', '~> 0.1'
  spec.add_dependency 'stopwords_en', '~> 0.1'
  spec.add_dependency 'tagger_en', '~> 0.1'
  spec.add_dependency 'termfreq_en', '~> 0.2'
  spec.add_dependency 'textnorm_en', '~> 0.1'
  spec.add_dependency 'tokenizer_en', '~> 0.1'

  spec.add_development_dependency 'kramdown' # YARD markdown provider
  spec.add_development_dependency 'rake'
  spec.add_development_dependency 'rdoc'
  spec.add_development_dependency 'rspec', '~> 3.13'
  spec.add_development_dependency 'rubocop', '~> 1.93'
  spec.add_development_dependency 'yard'
end
