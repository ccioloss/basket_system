# frozen_string_literal: true

require_relative 'money'

module BasketSystem
  # Represents a single delivery rule (threshold based)
  class DeliveryRule
    attr_reader :threshold_cents, :fee_cents

    def initialize(threshold_cents:, fee_cents:)
      @threshold_cents = threshold_cents
      @fee_cents = fee_cents
    end

    def applies?(subtotal_cents)
      subtotal_cents < threshold_cents
    end

    def fee
      Money.new(fee_cents)
    end
  end
end
