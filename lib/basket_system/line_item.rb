# frozen_string_literal: true

module BasketSystem
  # Represents a product and its quantity inside a basket
  class LineItem
    attr_reader :product, :quantity

    def initialize(product)
      @product = product
      @quantity = 0
    end

    def increment
      @quantity += 1
    end

    def total_cents
      unit_price_cents * quantity
    end

    def unit_price_cents
      (product.price * 100).round
    end
  end
end
