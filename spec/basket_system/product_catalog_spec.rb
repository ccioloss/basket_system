require 'spec_helper'

RSpec.describe BasketSystem::ProductCatalog do
  let(:products) do
    [
      BasketSystem::Product.new('R01', 'Red Widget', 32.95),
      BasketSystem::Product.new('G01', 'Green Widget', 24.95),
      BasketSystem::Product.new('B01', 'Blue Widget', 7.95)
    ]
  end

  subject(:catalog) { described_class.new(products) }

  describe '#find_by_code' do
    it 'finds existing products by code' do
      product = catalog.find_by_code('R01')
      
      expect(product.code).to eq('R01')
      expect(product.name).to eq('Red Widget')
      expect(product.price).to eq(32.95)
    end

    it 'returns nil for non-existent product codes' do
      product = catalog.find_by_code('INVALID')
      
      expect(product).to be_nil
    end

    it 'is case sensitive' do
      product = catalog.find_by_code('r01')  # lowercase
      
      expect(product).to be_nil
    end
  end

  describe '#all' do
    it 'returns all products in the catalog' do
      all_products = catalog.all
      
      expect(all_products).to eq(products)
      expect(all_products.size).to eq(3)
    end
  end

  describe '#initialize' do
    it 'accepts an array of products' do
      expect { catalog }.not_to raise_error
    end

    it 'works with empty product list' do
      empty_catalog = described_class.new([])
      
      expect(empty_catalog.all).to be_empty
      expect(empty_catalog.find_by_code('R01')).to be_nil
    end
  end
end
