nlp_tools_en
============

Small NLP tools for English, installed together. This gem has no code of its own: it depends on the tools below, each a gem with its own command, documentation and repository.

| Tool | Command | What it does | Repository |
|---|---|---|---|
| tokenizer_en | `tokenizer_en` | Cuts a text into words, numbers and punctuation marks, each with its position; cuts contractions as the Penn Treebank does (`do` + `n’t`). | [codeberg.org/anantone/tokenizer_en](https://codeberg.org/anantone/tokenizer_en) |
| sentences_en | `sentences_en` | Cuts a text into sentences, each with its position and its tokens; keeps `Mr.`, `p. 3` and `“Come!” he said` whole. | [codeberg.org/anantone/sentences_en](https://codeberg.org/anantone/sentences_en) |
| textnorm_en | `textnorm_en` | Normalizes text: Unicode form, spaces, apostrophes, and on request lowercase, accents, punctuation. | [codeberg.org/anantone/textnorm_en](https://codeberg.org/anantone/textnorm_en) |
| stemmer_en | `stemmer_en` | Gives the stem of words, following the Snowball algorithm (Porter2): `running` gives `run`, `connections` gives `connect`. | [codeberg.org/anantone/stemmer_en](https://codeberg.org/anantone/stemmer_en) |
| lemmatizer_en | `lemmatizer_en` | Gives the lemma of words, their dictionary form, from WordNet: `children` gives `child`, `ran` gives `run`. | [codeberg.org/anantone/lemmatizer_en](https://codeberg.org/anantone/lemmatizer_en) |
| tagger_en | `tagger_en` | Gives the part of speech of each word of a sentence (noun, verb, adjective…), from its neighbours: in "They saw the saw", a verb then a noun. | [codeberg.org/anantone/tagger_en](https://codeberg.org/anantone/tagger_en) |
| stopwords_en | `stopwords_en` | Removes stop words (`the`, `of`, `is`…): a basic list taken from Snowball, an extended one on request. | [codeberg.org/anantone/stopwords_en](https://codeberg.org/anantone/stopwords_en) |
| termfreq_en | `termfreq_en` | Counts the words of a text and gives the share of each, most frequent first; on request without stop words, or by stem. Also counts runs of words (n-grams) and finds the pairs of words that go together (collocations). | [codeberg.org/anantone/termfreq_en](https://codeberg.org/anantone/termfreq_en) |
| concordance | `concordance` | Finds every use of a word or a phrase and shows each with the words around it, or where in the text the uses are. Works for any language that puts spaces between words. | [codeberg.org/anantone/concordance](https://codeberg.org/anantone/concordance) |
| phonemizer | `phonemize` | Gives the pronunciation in IPA, through the espeak-ng program (voice `en-us`). | [codeberg.org/anantone/phonemizer](https://codeberg.org/anantone/phonemizer) |
| phonemizer_ffi | `phonemize_ffi` | The same, through the espeak-ng library: much faster on large batches. | [codeberg.org/anantone/phonemizer_ffi](https://codeberg.org/anantone/phonemizer_ffi) |

Each repository's README has the full rules, options and limits.


Installation
----------------------------------------------------------------

```bash
gem install nlp_tools_en
```

This installs the eleven gems and their commands. The phonemizers also need espeak-ng: its program for `phonemize`, its library for `phonemize_ffi`.

```bash
apt install espeak-ng          # Debian/Ubuntu, the program
apt install libespeak-ng-dev   # Debian/Ubuntu, the library
brew install espeak-ng         # macOS, both
```

The two phonemizers give the same output. `phonemize` starts the espeak-ng program once per word, which is fine for a few words; `phonemize_ffi` calls the library directly and is the one for large batches.


Command line
----------------------------------------------------------------

```bash
tokenizer_en "She doesn’t know."            # one token per line
sentences_en "It rains. Too bad!"           # one sentence per line
textnorm_en --lowercase "She  doesn’t know"
stemmer_en running connections              # the stem of each word
lemmatizer_en running children              # the lemma of each word
tokenizer_en "They saw the saw." | tagger_en  # each word and its part of speech
stopwords_en "the cat is on the table"     # the text without its stop words
termfreq_en --stopwords "The cat sleeps, the dog sleeps."  # each word, its count and its share
termfreq_en --ngrams 3 --stopwords novel.txt  # the runs of three words
termfreq_en --collocations novel.txt         # the pairs of words that go together, with a score
concordance "dare say" novel.txt              # each use of the phrase, in its context
concordance --plot Wickham novel.txt         # where in the text the uses are
phonemize --language en-us "the friends"
phonemize_ffi --language en-us "the friends"
```

Each command has `--help`.


In Ruby
----------------------------------------------------------------

```ruby
require "nlp_tools_en"  # loads the tokenizer, the sentence splitter, the normalizer, the stemmer, the lemmatizer, the tagger, the stop words, the word counter and the concordancer
require "phonemizer"    # or "phonemizer_ffi", for large batches: never both

TokenizerEn.tokenize("She doesn’t know.").map(&:text)
# => ["She", "does", "n’t", "know", "."]

SentencesEn.split("It rains. Too bad!").map(&:text)
# => ["It rains.", "Too bad!"]

TextnormEn.normalize("She  doesn’t know", lowercase: true)
# => "she doesn't know"

StemmerEn.stem(%w[running connections])
# => ["run", "connect"]

LemmatizerEn.lemma(%w[running children])
# => ["run", "child"]

words = %w[She left the meeting early .]
TaggerEn.tag(words)
# => ["PRON", "VERB", "DET", "NOUN", "ADV", "PUNCT"]

LemmatizerEn.lemma(words, pos: TaggerEn.tag(words))  # the lemma chosen from the part of speech
# => ["she", "leave", "the", "meeting", "early", "."]

StopwordsEn.filter(%w[the cat is on the table])
# => ["cat", "table"]

TermfreqEn.count(TermfreqEn.terms("The cat sleeps, the dog sleeps.", stopwords: true))
# => {"sleeps"=>2, "cat"=>1, "dog"=>1}

TermfreqEn.ngrams("She drank a cup of tea", 3, stopwords: true)
# => ["drank a cup", "cup of tea"]

Concordance.find("The cat sleeps. A cat sees the dog.", "cat", width: 7).map { |use| [use.left, use.text, use.right] }
# => [["The ", "cat", " sleeps"], ["eps. A ", "cat", " sees t"]]

Phonemizer.phonemize("the friends", language: "en-us")
# => "ðə fɹɛndz"
```

The two phonemizers have the same `Phonemizer.phonemize`, so the rest of the code does not change with the one you load. Both define the `Phonemizer` module, which is why this gem loads neither and only one can be required in a program.

To keep positions in the original text, tokenize first, then normalize or stem each token. Remove stop words before stemming: the lists hold whole words, not stems. `TermfreqEn.terms` does these steps in that order. The stem and the lemma both serve to bring the forms of a word together: the stem is given by rules and is not always a word (`connect` for `connections`, but `universiti` for `university`), the lemma comes from a dictionary and is one (`child` for `children`). Give the phonemizer whole phrases, not single tokens: the pronunciation of a word can depend on the next one.


For poetry
----------------------------------------------------------------

None of these tools scans English verse. [prosodic](https://github.com/quadrismegistus/prosodic), by Ryan Heuser and others, does. It is a Python library, not a gem, and `nlp_tools_en` does not install it.

| Tool | Language | What it does | Repository |
|---|---|---|---|
| prosodic | Python | Finds the stressed and unstressed syllables of each line, names the metre (iambic pentameter…) and the rhyme scheme; takes pronunciations from the CMU dictionary, and from espeak for the other words. | [github.com/quadrismegistus/prosodic](https://github.com/quadrismegistus/prosodic) |

```bash
pip install prosodic   # also needs espeak
```

It can be tried online, without installing anything, at [prosodic.app](https://prosodic.app).

For French verse, there is a Ruby gem by the author of these tools, [scansion](https://github.com/anantone/scansion).


Development
----------------------------------------------------------------

```bash
bundle install
bundle exec rake              # specs + rubocop
```


License
----------------------------------------------------------------

MIT for this gem. Each tool has its own license, given in its repository; lemmatizer_en holds tables taken from WordNet, under WordNet's license, and tagger_en a model derived from the UD English EWT treebank, under CC BY-SA 4.0.
