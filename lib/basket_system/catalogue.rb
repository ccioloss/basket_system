# frozen_string_literal: true

require_relative 'product'

module BasketSystem
  # Product catalog that provides product lookup by code
  class ProductCatalog
    def initialize(products)
      @products = products
    end

    def find_by_code(code)
      @products.find { |product| product.code == code }
    end

    def all
      @products
    end
  end
end
