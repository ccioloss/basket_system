# frozen_string_literal: true

module BasketSystem
  # Lightweight money helper for cents based arithmetic avoiding float issues.
  class Money
    include Comparable

    attr_reader :cents

    def initialize(cents)
      @cents = Integer(cents)
    end

    def +(other) = Money.new(cents + other.cents)
    def -(other) = Money.new(cents - other.cents)
    def *(n) = Money.new((cents * n).round)
    def /(n) = Money.new((cents / n.to_f).round)

    def <=>(other) = cents <=> other.cents

    def to_f = cents / 100.0
    def to_s = format('%.2f', to_f)

    ZERO = Money.new(0)
  end
end
