require 'spec_helper'

RSpec.describe BasketSystem::Offer do
  subject(:offer) { described_class.new }

  let(:red_widget) { BasketSystem::Product.new('R01', 'Red Widget', 32.95) }
  let(:green_widget) { BasketSystem::Product.new('G01', 'Green Widget', 24.95) }
  let(:blue_widget) { BasketSystem::Product.new('B01', 'Blue Widget', 7.95) }

  describe '#apply' do
    it 'returns 0 discount when no red widgets are present' do
      products = [green_widget, blue_widget]
      
      expect(offer.apply(products)).to eq(0.0)
    end

    it 'returns 0 discount when only one red widget is present' do
      products = [red_widget]
      
      expect(offer.apply(products)).to eq(0.0)
    end

    it 'applies discount for exactly two red widgets' do
      products = [red_widget, red_widget]
      
      expect(offer.apply(products)).to eq(16.475)
    end

    it 'applies discount for three red widgets (only one pair gets discount)' do
      products = [red_widget, red_widget, red_widget]
      
      expect(offer.apply(products)).to eq(16.475)  # Only one pair
    end

    it 'applies discount for four red widgets (two pairs get discount)' do
      products = [red_widget, red_widget, red_widget, red_widget]
      
      expect(offer.apply(products)).to eq(32.95)  # Two pairs: 16.475 * 2
    end

    it 'ignores non-red widgets in discount calculation' do
      products = [red_widget, red_widget, green_widget, blue_widget]
      
      expect(offer.apply(products)).to eq(16.475)
    end

    it 'works with mixed product orders' do
      products = [green_widget, red_widget, blue_widget, red_widget, red_widget, red_widget]
      
      expect(offer.apply(products)).to eq(32.95)  # 4 red widgets = 2 pairs
    end
  end

  describe '#apply_cents' do
    it 'returns 0 discount when no red widgets are present' do
      products = [green_widget, blue_widget]
      
      expect(offer.apply_cents(products)).to eq(0)
    end

    it 'returns 0 discount when only one red widget is present' do
      products = [red_widget]
      
      expect(offer.apply_cents(products)).to eq(0)
    end

    it 'applies discount in cents for exactly two red widgets' do
      products = [red_widget, red_widget]
      
      expect(offer.apply_cents(products)).to eq(1648)
    end

    it 'applies discount in cents for four red widgets' do
      products = [red_widget, red_widget, red_widget, red_widget]
      
      expect(offer.apply_cents(products)).to eq(3296)  # 1648 * 2
    end
  end

  describe 'private methods' do
    it 'correctly identifies eligibility for discount' do
      products_with_one = [red_widget]
      products_with_two = [red_widget, red_widget]
      
      expect(offer.send(:eligible_for_discount?, products_with_one)).to be false
      expect(offer.send(:eligible_for_discount?, products_with_two)).to be true
    end

    it 'correctly counts red widgets' do
      products = [red_widget, green_widget, red_widget, blue_widget]
      
      expect(offer.send(:red_widget_count, products)).to eq(2)
    end

    it 'correctly calculates discount pairs' do
      products_with_two = [red_widget, red_widget]
      products_with_five = [red_widget] * 5
      
      expect(offer.send(:discount_pairs_count, products_with_two)).to eq(1)
      expect(offer.send(:discount_pairs_count, products_with_five)).to eq(2)
    end
  end

  describe 'constants' do
    it 'has properly defined constants' do
      expect(described_class::RED_WIDGET_CODE).to eq('R01')
      expect(described_class::RED_WIDGET_HALF_PRICE).to eq(16.475)
      expect(described_class::RED_WIDGET_HALF_PRICE_CENTS).to eq(1648)
      expect(described_class::MINIMUM_WIDGETS_FOR_DISCOUNT).to eq(2)
    end
  end
end
