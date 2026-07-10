# frozen_string_literal: true

require_relative '../caesar_cipher'
RSpec.describe String do
  describe '#caesar_cipher' do
    before do
      allow(self).to receive_messages(uppercase: 66, lowercase: 98)
    end

    it 'calls uppercase method when an uppercase letter is given' do
      caesar_cipher('A', 1)
      expect(self).to have_received(:uppercase)
    end

    it 'does not call uppercase method when a lowercase letter is given' do
      caesar_cipher('a', 1)
      expect(self).not_to have_received(:uppercase)
    end

    it 'calls lowercase method when a lowercase letter is given' do
      caesar_cipher('a', 1)
      expect(self).to have_received(:lowercase)
    end

    it 'does not call lowercase method when an uppercase letter is given' do
      caesar_cipher('A', 1)
      expect(self).not_to have_received(:lowercase)
    end

    it 'does not call either method when a non-letter character is given' do
      caesar_cipher('!', 1)
      aggregate_failures 'checking both methods' do
        expect(self).not_to have_received(:uppercase)
        expect(self).not_to have_received(:lowercase)
      end
    end

    it 'calls uppercase and lowercase method multiple times each' do
      caesar_cipher('AAAaaa', 1)
      aggregate_failures 'checking both methods' do
        expect(self).to have_received(:uppercase).thrice
        expect(self).to have_received(:lowercase).thrice
      end
    end

    it 'retuns a string' do
      string = caesar_cipher('Aa!', 1)
      expect(string).to be_a(described_class)
    end
  end

  describe '#uppercase' do
    it 'returns the ascii plus shift' do
      letter = 'A'.ord
      ascii = uppercase(letter, 1).chr
      expect(ascii).to eq('B')
    end

    it 'wraps from Z to A if necessary' do
      letter = 'Z'.ord
      ascii = uppercase(letter, 1).chr
      expect(ascii).to eq('A')
    end

    it 'wraps from A to Z if necessary' do
      letter = 'A'.ord
      ascii = uppercase(letter, -1).chr
      expect(ascii).to eq('Z')
    end
  end

  describe '#lowercase' do
    it 'returns the ascii plus shift' do
      letter = 'a'.ord
      ascii = lowercase(letter, 1).chr
      expect(ascii).to eq('b')
    end

    it 'wraps from z to a if necessary' do
      letter = 'z'.ord
      ascii = lowercase(letter, 1).chr
      expect(ascii).to eq('a')
    end

    it 'wraps from a to z if necessary' do
      letter = 'a'.ord
      ascii = lowercase(letter, -1).chr
      expect(ascii).to eq('z')
    end
  end
end
