# frozen_string_literal: true

module BasketSystem
  # Immutable value object representing a product
  class Product
    attr_reader :code, :name, :price

    def initialize(code, name, price)
      @code = code.to_s.freeze
      @name = name.to_s.freeze
      @price = Float(price)
      freeze # Make the entire object immutable
    end

    def price_cents
      (price * 100).round
    end

    def ==(other)
      other.is_a?(Product) && 
        code == other.code && 
        name == other.name && 
        price == other.price
    end

    alias eql? ==

    def hash
      [code, name, price].hash
    end
  end
end
