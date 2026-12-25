# frozen_string_literal: true

RSpec.describe NlpToolsEn do
  it 'loads the tools' do
    expect([TokenizerEn, SentencesEn, TextnormEn, StemmerEn, LemmatizerEn, TaggerEn, StopwordsEn,
            TermfreqEn, Concordance]).to all(be_a(Module))
  end

  it 'leaves the choice of a phonemizer' do
    expect(defined?(Phonemizer)).to be_nil
  end

  it 'depends on the gems it loads' do
    spec = Gem::Specification.load(File.expand_path('../nlp_tools_en.gemspec', __dir__))
    expect(spec.runtime_dependencies.map(&:name))
      .to eq(%w[concordance lemmatizer_en phonemizer phonemizer_ffi sentences_en stemmer_en stopwords_en tagger_en
                termfreq_en textnorm_en tokenizer_en])
  end

  it 'gives tokens that can be normalized' do
    tokens = TokenizerEn.tokenize('She doesn’t know.').map(&:text)
    expect(tokens).to eq(%w[She does n’t know .])
    expect(TextnormEn.normalize(tokens.first, lowercase: true)).to eq('she')
  end

  it 'gives tokens that can be stemmed' do
    tokens = TokenizerEn.tokenize('The dogs were running.').map(&:text)
    expect(StemmerEn.stem(tokens)).to eq(%w[the dog were run .])
  end

  it 'gives tokens that can be lemmatized' do
    tokens = TokenizerEn.tokenize('The dogs weren’t running.').map(&:text)
    expect(LemmatizerEn.lemma(tokens)).to eq(%w[the dog be not run .])
  end

  it 'gives tokens that can be tagged, and tags that choose the lemma' do
    tokens = TokenizerEn.tokenize('She left the meeting early.').map(&:text)
    tags = TaggerEn.tag(tokens)
    expect(tags).to eq(%w[PRON VERB DET NOUN ADV PUNCT])
    expect(LemmatizerEn.lemma(tokens, pos: tags)).to eq(%w[she leave the meeting early .])
  end

  it 'gives tokens that can be filtered' do
    tokens = TokenizerEn.tokenize('She doesn’t know the dogs.').map(&:text)
    expect(StopwordsEn.filter(tokens)).to eq(%w[know dogs .])
  end

  it 'counts the words of a text' do
    words = TermfreqEn.terms('The cat sleeps, the dog sleeps.', stopwords: true)
    expect(TermfreqEn.count(words)).to eq('sleeps' => 2, 'cat' => 1, 'dog' => 1)
  end

  it 'gives words that can be looked up in their context' do
    text = 'The cat sleeps. A cat sees the dog.'
    word = TermfreqEn.top(TermfreqEn.terms(text, stopwords: true), 1).first.first
    expect(Concordance.find(text, word).map(&:text)).to eq(%w[cat cat])
  end
end
