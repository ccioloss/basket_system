require 'spec_helper'

RSpec.describe BasketSystem::Product do
  describe '#initialize' do
    it 'creates a product with valid attributes' do
      product = described_class.new('R01', 'Red Widget', 32.95)
      
      expect(product.code).to eq('R01')
      expect(product.name).to eq('Red Widget')
      expect(product.price).to eq(32.95)
    end

    it 'freezes the product to make it immutable' do
      product = described_class.new('R01', 'Red Widget', 32.95)
      
      expect(product).to be_frozen
      expect(product.code).to be_frozen
      expect(product.name).to be_frozen
    end

    it 'converts price to float' do
      product = described_class.new('R01', 'Red Widget', '32.95')
      
      expect(product.price).to eq(32.95)
      expect(product.price).to be_a(Float)
    end
  end

  describe '#price_cents' do
    it 'converts price to cents correctly' do
      product = described_class.new('R01', 'Red Widget', 32.95)
      
      expect(product.price_cents).to eq(3295)
    end

    it 'handles rounding for fractional cents' do
      product = described_class.new('TEST', 'Test Product', 10.999)
      
      expect(product.price_cents).to eq(1100)
    end
  end

  describe 'equality methods' do
    let(:product1) { described_class.new('R01', 'Red Widget', 32.95) }
    let(:product2) { described_class.new('R01', 'Red Widget', 32.95) }
    let(:product3) { described_class.new('G01', 'Green Widget', 24.95) }

    it 'returns true for products with same attributes' do
      expect(product1).to eq(product2)
      expect(product1.eql?(product2)).to be true
    end

    it 'returns false for products with different attributes' do
      expect(product1).not_to eq(product3)
      expect(product1.eql?(product3)).to be false
    end

    it 'has consistent hash values for equal products' do
      expect(product1.hash).to eq(product2.hash)
    end

    it 'can be used as hash keys' do
      hash = { product1 => 'value1', product3 => 'value3' }
      
      expect(hash[product2]).to eq('value1')  # product2 equals product1
      expect(hash[product3]).to eq('value3')
    end
  end
end
