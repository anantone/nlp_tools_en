# frozen_string_literal: true

require 'tokenizer_en'
require 'sentences_en'
require 'textnorm_en'
require 'stemmer_en'
require 'lemmatizer_en'
require 'tagger_en'
require 'stopwords_en'
require 'termfreq_en'
require 'concordance'
require_relative 'nlp_tools_en/version'

# The NLP tools for English, loaded together: TokenizerEn, SentencesEn,
# TextnormEn, StemmerEn, LemmatizerEn, TaggerEn, StopwordsEn, TermfreqEn and
# Concordance.
# This gem has no code of its own.
#
# The gem installs two phonemizers, phonemizer and phonemizer_ffi, and loads
# neither: both define the Phonemizer module, so only one can be required.
module NlpToolsEn
end
