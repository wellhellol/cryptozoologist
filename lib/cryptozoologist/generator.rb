module Cryptozoologist
  module Generator
    extend self

    # Generates sentence_count sentences, ranging in length from 10-16 words,
    # using the dictionaries from your config.
    #
    def lorem(sentence_count)
      sentences = []
      order = Cryptozoologist.configuration.order
      sentence_count.times do
        words = []
        length = rand(9..16)
        per_dictionary = length / order.length

        order.each do |library|
          words += Dictionary.send(library).sample(per_dictionary)
          words << Dictionary.filler.sample
        end

        words.shuffle!
        sentence = words.join(" ")
        sentence.capitalize!
        sentence << Dictionary.punctuation.sample
        sentences << sentence
      end

      sentences.join(" ")
    end

    # Generates a string using the dictionaries and delimiter from your config.
    #
    def random
      delimiter = Cryptozoologist.configuration.delimiter
      words = Cryptozoologist.configuration.order.map do |library|
        Dictionary.send(library).sample.split(" ").join(delimiter)
      end

      words.join(delimiter)
    end

    # Generates a string for a street address with a number and street. Only
    # uses animal dictionaries and does not respect config exclusions.
    #
    def street_address
      number = rand(1..9000)
      street = Dictionary.animals.sample
      street = street.split(" ").map! {|word| word.capitalize! }.join(" ")
      "#{number} #{street} #{Dictionary.addresses.sample}"
    end

    # Generates a string for a U.S. state name which is partially replaced by
    # alliterative words from other dictionaries (e.g. "Oregon" can become "Oregoose" or "Orabbit")
    # Does not respect config exclusions
    # Note: optional arguments desired_library is an String containing the single replacement word of your choice
    # desired_state is a String of the specific state name of your choice
    #{}`desired_replace_index` is an integer that allows you to specify whether the first
    #or second word will be replaced, or in the case of a one-word state - which letter is replaced
    def state(desired_state, desired_library, desired_replace_index)
      libraries = desired_library || [:animals, :clothing, :colors]
      state_name = desired_state || Dictionary.states.sample
      has_two_words = state_name.index(" ")

      if has_two_words
        handle_two_word(state_name, libraries, desired_replace_index)
      else
        handle_one_word(state_name, libraries, desired_replace_index)
      end
    end

    def city
      exclude = Cryptozoologist.configuration.exclude
      cities_words = Cryptozoologist::Cities::Words.list
      cities_terminologies = Cryptozoologist::Cities::Terminologies.list
      words_formatted = exclude.include?(:words) ? [] : cities_words.map { |word| " #{word.capitalize}" }
      terminologies = exclude.include?(:terminologies) ? [] : cities_terminologies
      city_labels =  words_formatted + terminologies

      "#{one_word_animals.sample.capitalize}#{city_labels.sample}"
    end

    def full_name
      first_name = Cryptozoologist::Dictionaries::People::FirstName.list.sample
      last_name = Cryptozoologist::Dictionaries::People::LastName.list.sample

      "#{first_name} #{last_name}#{one_word_animals.sample.capitalize}"
    end

    private

    # Completely replaces one random word from the state with an alliterative word from libraries
    def handle_two_word(state_name, libraries, desired_replace_index)
      words = state_name.split(" ")
      index = desired_replace_index || rand(0..1)
      raise ArgumentError, "No word at position #{index} in #{state_name.inspect}" if words[index].nil?

      words[index] = get_alliteration(libraries, words[index][0]).capitalize
      words.join(" ")
    end

    # Selects a random letter from state_name, and finds an alliterative word from libraries for replacement
    def handle_one_word(state_name, libraries, desired_replace_index)
      index = desired_replace_index || replaceable_positions(state_name, libraries).sample
      raise ArgumentError, "No letter to replace in #{state_name.inspect}" if index.nil?
      raise ArgumentError, "No letter at position #{index} in #{state_name.inspect}" if state_name[index].nil?

      insert_word = get_alliteration(libraries, state_name[index]).downcase

      # If the replacement is longer than the rest of the state name, it replaces the rest.
      # Otherwise, it replaces only the one letter.
      if insert_word.length > (state_name.length - index) && index > 0
        final_word = state_name[0...index] + insert_word
      else
        final_word = state_name.dup
        final_word[index] = insert_word
      end

      final_word.capitalize
    end

    # Every position whose letter starts at least one word, leaving out the last letter
    def replaceable_positions(state_name, libraries)
      (0...state_name.length - 1).select { |index| find_word(libraries, state_name[index]) }
    end

    def get_alliteration(libraries, key_letter)
      find_word(libraries, key_letter) || raise(ArgumentError, "No word starts with #{key_letter.inspect}")
    end

    # Finds a word that begins with key_letter, trying libraries in random order and then animals.
    # A String is a replacement word chosen by the caller, so it always matches.
    def find_word(libraries, key_letter)
      return libraries if libraries.is_a?(String)

      [*libraries.shuffle, :animals].each do |library|
        matches = Dictionary.send(library).select { |word| word.start_with?(key_letter, key_letter.downcase) }
        return matches.sample if matches.any?
      end

      nil
    end

    def one_word_animals
      Dictionary.animals.select {|animal| animal.split(' ').count == 1}
    end
  end
end
