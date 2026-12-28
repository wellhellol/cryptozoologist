require 'spec_helper'

describe Cryptozoologist do
  context '#lorem' do
    it 'returns a string' do
      expect(Cryptozoologist.lorem(1)).to be_instance_of(String)
    end

    it 'defaults to one sentence if an argument is not provided' do
      expect(Cryptozoologist.lorem).to be_instance_of(String)
      expect(Cryptozoologist::Dictionary.punctuation.include?(Cryptozoologist.lorem[-1])).to be true
    end

    it 'generates the number of sentences requested' do
      sentence = Cryptozoologist.lorem(3)
      punctuation = sentence.scan(/[.|?|!]/)
      expect(punctuation.length).to eq(3)
    end
  end

  context '#random' do
    it 'returns a string' do
      expect(Cryptozoologist.random).to be_instance_of(String)
    end

    it 'returns a string with the delimiter' do
      expect(Cryptozoologist.random.match('-')).to be_instance_of(MatchData)
    end

    describe('with quantity') do
      let(:test_quantity_library) { ["quantity"] }

      before do
        allow(Cryptozoologist::Dictionary).to receive(:send).and_call_original
        allow(Cryptozoologist::Dictionary).to receive(:send).with(:quantity).and_return(test_quantity_library)
        Cryptozoologist.configure do |config|
          config.include = [:quantity]
          config.delimiter = "_"
        end
      end

      it 'returns a string with quantity' do
        random = Cryptozoologist.random.split("_")
        expect(Cryptozoologist::Dictionaries::Quantity.list.include?(random.first)).to be true
      end

      it 'only has one word from the quantity list' do
        allow(Cryptozoologist::Dictionary).to receive(:send).with(:animals).and_return(["giant sloth"])
        random = Cryptozoologist.random.split("_")
        expect(random.count("quantity")).to eq(1)
      end
    end
  end

  context '#random with words that contain spaces' do
    it 'puts the delimiter in place of every space' do
      allow(Cryptozoologist::Dictionary).to receive(:colors).and_return(["burnt orange"])
      allow(Cryptozoologist::Dictionary).to receive(:animals).and_return(["giant sloth"])
      allow(Cryptozoologist::Dictionary).to receive(:clothing).and_return(["trench coat"])

      expect(Cryptozoologist.random).to eq("burnt-orange-giant-sloth-trench-coat")
    end
  end

  context '#random with a repeated list in the order' do
    it 'puts a delimiter between every word' do
      allow(Cryptozoologist::Dictionary).to receive(:animals).and_return(["sloth"])
      allow(Cryptozoologist::Dictionary).to receive(:colors).and_return(["orange"])
      Cryptozoologist.configure do |config|
        config.order = [:animals, :colors, :animals]
      end

      expect(Cryptozoologist.random).to eq("sloth-orange-sloth")
    end
  end

  context '#street_address' do
    before do
      @street = Cryptozoologist.street_address.split(" ")
    end

    it 'includes a number' do
      expect(@street.first.to_i).to be > 0
      expect(@street.first.to_i).to be < 9001
    end

    it 'includes an animal' do
      street = @street
      street.pop
      street.shift
      street = street.join(" ").downcase
      expect(Cryptozoologist::Dictionary.animals.include?(street)).to be true
    end

    it 'includes an address label' do
      expect(Cryptozoologist::Dictionary.addresses.include?(@street.last)).to be true
    end
  end

  context '#state' do

    it 'handles a one word state' do
      expect(Cryptozoologist.state("Washington", "Seal", 2)).to eq('Wasealhington')
    end

    it 'handles a two word state' do
      expect(Cryptozoologist.state("North Dakota", "Necktie", 0)).to eq('Necktie Dakota')
    end

    it 'handles a replacement word longer than the remainder of the state name' do
      expect(Cryptozoologist.state("California", "Iguana", 8)).to eq('Californiguana')
    end

    it 'handles a replacement word shorter than the remainder of the state name' do
      expect(Cryptozoologist.state("Oregon", "Rat", 1)).to eq('Orategon')
    end

    it 'keeps the rest of the name when the first letter is replaced' do
      expect(Cryptozoologist.state("Utah", "unicorn", 0)).to eq('Unicorntah')
    end

    it 'keeps the rest of the name when the replacement is exactly as long' do
      expect(Cryptozoologist.state("Oregon", "Rat", 3)).to eq('Oreraton')
    end

    it 'replaces a word with a capitalized match from the requested list' do
      allow(Cryptozoologist::Dictionary).to receive(:colors).and_return(["orange", "navy"])
      allow(Cryptozoologist::Dictionary).to receive(:animals).and_return(["newt"])

      expect(Cryptozoologist.state("New York", [:colors], 0)).to eq('Navy York')
    end

    it 'tries every requested list before giving up' do
      allow(Cryptozoologist::Dictionary).to receive(:colors).and_return(["onyx"])
      allow(Cryptozoologist::Dictionary).to receive(:clothing).and_return(["hat"])
      allow(Cryptozoologist::Dictionary).to receive(:animals).and_return(["sloth"])

      states = Array.new(50) { Cryptozoologist.state("Oregon", [:colors, :clothing], 0) }
      expect(states.uniq).to eq(['Onyxregon'])
    end

    it 'replaces either word of a two word state' do
      states = Array.new(200) { Cryptozoologist.state("New York") }

      expect(states.grep(/\ANew /)).not_to eq(states)
      expect(states.grep(/ York\z/)).not_to eq(states)
    end

    it 'never picks the last letter' do
      allow(Cryptozoologist::Dictionary).to receive_messages(colors: ["sage"], clothing: ["sash"], animals: ["sloth"])

      expect { Cryptozoologist.state("Kansas", [:animals], 5) }.not_to raise_error
      expect { Cryptozoologist.state("Texas") }.to raise_error(ArgumentError, /Texas/)
    end

    it 'accepts a frozen state name' do
      expect(Cryptozoologist.state("Oregon".freeze, "Rat", 1)).to eq('Orategon')
    end

    it 'never picks the apostrophe in Hawai\'i' do
      expect { 200.times { Cryptozoologist.state("Hawai'i".dup) } }.not_to raise_error
    end

    it 'never picks a letter that has no matching word' do
      Cryptozoologist.configure do |config|
        config.exclude = [:common]
      end

      expect { 200.times { Cryptozoologist.state("Texas".dup) } }.not_to raise_error
    end

    it 'falls back to animals when the requested lists have no matching word' do
      expect(Cryptozoologist.state("Texas".dup, [:clothing], 2)).to match(/\ATex/)
    end

    it 'replaces any character when given a replacement word' do
      expect(Cryptozoologist.state("Hawai'i".dup, "Rat", 5)).to eq('Hawairat')
    end

    it 'raises when no word starts with the requested letter' do
      expect { Cryptozoologist.state("Hawai'i".dup, nil, 5) }.to raise_error(ArgumentError, /"'"/)
    end

    [nil, "Rat"].each do |replacement|
      it "raises when the position is outside the name and the replacement is #{replacement.inspect}" do
        expect { Cryptozoologist.state("Oregon".dup, replacement, 99) }.to raise_error(ArgumentError, /99/)
        expect { Cryptozoologist.state("New York", replacement, 2) }.to raise_error(ArgumentError, /2/)
      end
    end

    it 'raises when no letter in the name is usable' do
      expect { Cryptozoologist.state("1234".dup) }.to raise_error(ArgumentError, /1234/)
      expect { Cryptozoologist.state("".dup) }.to raise_error(ArgumentError)
    end
  end

  context '#city' do
    before do
      @city = Cryptozoologist.city
    end

    it 'should return a string' do
      expect(@city).to be_instance_of(String)
    end

    it 'should include an animal' do
      has_animal = false
      Cryptozoologist::Dictionary.animals.each do |animal|
        has_animal = @city.downcase.include?(animal) if @city.downcase.include?(animal)
      end

      expect(has_animal).to be true
    end

    it 'should include a city label' do
      has_city = false
      Cryptozoologist::Dictionary.cities.each do |city|
        has_city = @city.downcase.include?(city) if @city.downcase.include?(city)
      end

      expect(has_city).to be true
    end
  end

  context '#full_name' do
    before do
      @person = Cryptozoologist.full_name
    end

    it 'should return datatype string' do
      expect(@person).to be_instance_of(String)
    end

    it 'should contain an animal' do
      has_animal = false
      Cryptozoologist::Dictionary.animals.each do |animal|
        has_animal = true if @person.downcase.include?(animal)
      end
      expect(has_animal).to be true
    end

    it 'should contain an adjective for the animal' do
      has_adjective = false
      Cryptozoologist::Dictionaries::People::LastName.list.each do |adjective|
        has_adjective = true if @person.include?(adjective)
      end
      expect(has_adjective).to be true
    end
  end
end
