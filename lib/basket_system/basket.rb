# frozen_string_literal: true

require_relative 'catalogue'
require_relative 'delivery_rules'
require_relative 'offers/buy_one_get_second_half_price'

module BasketSystem
  # Orchestrates basket pricing calculation with dependency injection
  class Basket
    def initialize(product_catalog, delivery_charge_rule, offer)
      @product_catalog = product_catalog
      @delivery_charge_rule = delivery_charge_rule
      @offer = offer
      @products = []
    end

    def add(product_code)
      product = find_product(product_code)
      @products << product if product
      self
    end

    def total
      # Use cent-based arithmetic to avoid floating point precision issues
      total_cents = calculate_subtotal_cents
      discount_cents = @offer.apply_cents(@products)
      subtotal_after_discount = total_cents - discount_cents
      delivery_cents = @delivery_charge_rule.calculate_cents(subtotal_after_discount)
      
      (subtotal_after_discount + delivery_cents) / 100.0
    end

    def total_formatted
      format('$%.2f', total)
    end

    def empty?
      @products.empty?
    end

    def product_count
      @products.size
    end

    private

    def find_product(product_code)
      @product_catalog.find_by_code(product_code)
    end

    def calculate_subtotal_cents
      @products.sum(&:price_cents)
    end
  end
end
