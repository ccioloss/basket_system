# frozen_string_literal: true

module BasketSystem
  # Calculates delivery charges based on tiered pricing thresholds
  class DeliveryChargeRule
    STANDARD_DELIVERY_THRESHOLD = 50.0
    REDUCED_DELIVERY_THRESHOLD = 90.0
    STANDARD_DELIVERY_FEE = 4.95
    REDUCED_DELIVERY_FEE = 2.95
    FREE_DELIVERY_FEE = 0.0

    STANDARD_DELIVERY_THRESHOLD_CENTS = 5000
    REDUCED_DELIVERY_THRESHOLD_CENTS = 9000
    STANDARD_DELIVERY_FEE_CENTS = 495
    REDUCED_DELIVERY_FEE_CENTS = 295
    FREE_DELIVERY_FEE_CENTS = 0

    def calculate(total_price)
      return FREE_DELIVERY_FEE if total_price >= REDUCED_DELIVERY_THRESHOLD
      return REDUCED_DELIVERY_FEE if total_price >= STANDARD_DELIVERY_THRESHOLD
      
      STANDARD_DELIVERY_FEE
    end

    def calculate_cents(total_cents)
      return FREE_DELIVERY_FEE_CENTS if total_cents >= REDUCED_DELIVERY_THRESHOLD_CENTS
      return REDUCED_DELIVERY_FEE_CENTS if total_cents >= STANDARD_DELIVERY_THRESHOLD_CENTS
      
      STANDARD_DELIVERY_FEE_CENTS
    end
  end
end
