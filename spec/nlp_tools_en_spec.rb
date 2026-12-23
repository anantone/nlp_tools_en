# frozen_string_literal: true

RSpec.describe NlpToolsEn do
  it 'loads the tools' do
    expect([TokenizerEn, SentencesEn, TextnormEn]).to all(be_a(Module))
  end

  it 'leaves the choice of a phonemizer' do
    expect(defined?(Phonemizer)).to be_nil
  end

  it 'depends on the gems it loads' do
    spec = Gem::Specification.load(File.expand_path('../nlp_tools_en.gemspec', __dir__))
    expect(spec.runtime_dependencies.map(&:name))
      .to eq(%w[phonemizer phonemizer_ffi sentences_en textnorm_en tokenizer_en])
  end

  it 'gives tokens that can be normalized' do
    tokens = TokenizerEn.tokenize('She doesn’t know.').map(&:text)
    expect(tokens).to eq(%w[She does n’t know .])
    expect(TextnormEn.normalize(tokens.first, lowercase: true)).to eq('she')
  end
end
