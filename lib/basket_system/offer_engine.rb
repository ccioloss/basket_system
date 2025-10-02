# frozen_string_literal: true

require_relative 'money'

module BasketSystem
  # Applies offers to a collection of line items, returning total discount
  class OfferEngine
    def initialize(offers)
      @offers = Array(offers)
    end

    def total_discount_cents(line_items)
      @offers.sum { |offer| offer.discount_cents(line_items) }
    end
  end
end
