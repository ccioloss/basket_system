require 'spec_helper'

RSpec.describe BasketSystem::DeliveryChargeRule do
  subject(:delivery_rule) { described_class.new }

  describe '#calculate' do
    it 'charges $4.95 for orders under $50' do
      expect(delivery_rule.calculate(0.01)).to eq(4.95)
      expect(delivery_rule.calculate(25.00)).to eq(4.95)
      expect(delivery_rule.calculate(49.99)).to eq(4.95)
    end

    it 'charges $2.95 for orders between $50-$89.99' do
      expect(delivery_rule.calculate(50.00)).to eq(2.95)
      expect(delivery_rule.calculate(75.50)).to eq(2.95)
      expect(delivery_rule.calculate(89.99)).to eq(2.95)
    end

    it 'charges nothing for orders $90 and above' do
      expect(delivery_rule.calculate(90.00)).to eq(0.0)
      expect(delivery_rule.calculate(100.00)).to eq(0.0)
      expect(delivery_rule.calculate(999.99)).to eq(0.0)
    end

    it 'handles edge cases at boundaries' do
      expect(delivery_rule.calculate(49.999)).to eq(4.95)
      expect(delivery_rule.calculate(50.000)).to eq(2.95)
      expect(delivery_rule.calculate(89.999)).to eq(2.95)
      expect(delivery_rule.calculate(90.000)).to eq(0.0)
    end
  end

  describe '#calculate_cents' do
    it 'charges 495 cents for orders under 5000 cents' do
      expect(delivery_rule.calculate_cents(1)).to eq(495)
      expect(delivery_rule.calculate_cents(2500)).to eq(495)
      expect(delivery_rule.calculate_cents(4999)).to eq(495)
    end

    it 'charges 295 cents for orders between 5000-8999 cents' do
      expect(delivery_rule.calculate_cents(5000)).to eq(295)
      expect(delivery_rule.calculate_cents(7550)).to eq(295)
      expect(delivery_rule.calculate_cents(8999)).to eq(295)
    end

    it 'charges nothing for orders 9000 cents and above' do
      expect(delivery_rule.calculate_cents(9000)).to eq(0)
      expect(delivery_rule.calculate_cents(10000)).to eq(0)
      expect(delivery_rule.calculate_cents(99999)).to eq(0)
    end
  end

  describe 'constants' do
    it 'has properly defined threshold constants' do
      expect(described_class::STANDARD_DELIVERY_THRESHOLD).to eq(50.0)
      expect(described_class::REDUCED_DELIVERY_THRESHOLD).to eq(90.0)
    end

    it 'has properly defined fee constants' do
      expect(described_class::STANDARD_DELIVERY_FEE).to eq(4.95)
      expect(described_class::REDUCED_DELIVERY_FEE).to eq(2.95)
      expect(described_class::FREE_DELIVERY_FEE).to eq(0.0)
    end

    it 'has consistent cent-based constants' do
      expect(described_class::STANDARD_DELIVERY_THRESHOLD_CENTS).to eq(5000)
      expect(described_class::REDUCED_DELIVERY_THRESHOLD_CENTS).to eq(9000)
      expect(described_class::STANDARD_DELIVERY_FEE_CENTS).to eq(495)
      expect(described_class::REDUCED_DELIVERY_FEE_CENTS).to eq(295)
      expect(described_class::FREE_DELIVERY_FEE_CENTS).to eq(0)
    end
  end
end
