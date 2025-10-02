# frozen_string_literal: true

require_relative '../money'

module BasketSystem
  module Offers
    # Abstract base for offers. Implement #discount_cents(line_items) -> Integer
    class Offer
      def discount_cents(_line_items)
        raise NotImplementedError
      end
    end
  end
end
