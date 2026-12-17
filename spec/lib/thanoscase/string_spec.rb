# frozen_string_literal: true

RSpec.describe String do
  describe '#thanoscase' do
    it 'shortens an even-length string to half its size' do
      expect('1234'.thanoscase.length).to eq(2)
    end

    it 'shortens an odd-length string to half its size plus one' do
      expect('12345'.thanoscase.length).to eq(3)
    end

    it 'keeps a single character string intact' do
      expect('a'.thanoscase).to eq('a')
    end

    it 'returns an empty string for an empty string' do
      expect(''.thanoscase).to eq('')
    end

    it 'keeps the surviving characters in their original order' do
      original = 'abcdefghijklmnopqrstuvwxyz'
      survivors = original.thanoscase.chars

      expect(survivors).to eq(original.chars.select { |c| survivors.include?(c) })
    end

    it 'does not modify the receiver' do
      str = +'Avengers'
      str.thanoscase

      expect(str).to eq('Avengers')
    end

    it 'returns a new object' do
      str = +'Avengers'

      expect(str.thanoscase).not_to equal(str)
    end

    it 'works on frozen strings' do
      expect('Avengers'.thanoscase.length).to eq(4)
    end

    it 'counts multibyte characters, not bytes' do
      expect('ñandú🫰'.thanoscase.length).to eq(3)
    end
  end

  describe '#thanoscase!' do
    it 'modifies the receiver in place' do
      str = +'Avengers'
      str.thanoscase!

      expect(str.length).to eq(4)
    end

    it 'returns the receiver itself' do
      str = +'Avengers'

      expect(str.thanoscase!).to equal(str)
    end

    it 'returns the receiver for an empty string' do
      str = +''

      expect(str.thanoscase!).to equal(str)
    end

    it 'raises on frozen strings' do
      expect { 'Avengers'.thanoscase! }.to raise_error(FrozenError)
    end
  end
end
