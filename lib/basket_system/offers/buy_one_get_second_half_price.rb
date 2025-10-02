module BasketSystem
  # Implements "buy one, get second half price" promotional offer
  # Uses Strategy pattern for extensible discount calculations
  class Offer
    RED_WIDGET_CODE = 'R01'
    RED_WIDGET_HALF_PRICE = 16.475
    RED_WIDGET_HALF_PRICE_CENTS = 1648
    MINIMUM_WIDGETS_FOR_DISCOUNT = 2

    def apply(products)
      return 0.0 unless eligible_for_discount?(products)
      
      discount_pairs_count(products) * RED_WIDGET_HALF_PRICE
    end

    def apply_cents(products)
      return 0 unless eligible_for_discount?(products)
      
      discount_pairs_count(products) * RED_WIDGET_HALF_PRICE_CENTS
    end

    private

    def eligible_for_discount?(products)
      red_widget_count(products) >= MINIMUM_WIDGETS_FOR_DISCOUNT
    end

    def red_widget_count(products)
      products.count { |product| product.code == RED_WIDGET_CODE }
    end

    def discount_pairs_count(products)
      red_widget_count(products) / 2
    end
  end
end
