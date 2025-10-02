#!/usr/bin/env ruby

require_relative 'lib/basket_system/product'
require_relative 'lib/basket_system/catalogue'  
require_relative 'lib/basket_system/delivery_rules'
require_relative 'lib/basket_system/offers/buy_one_get_second_half_price'
require_relative 'lib/basket_system/basket'

# Setup
products = [
  BasketSystem::Product.new('R01', 'Red Widget', 32.95),
  BasketSystem::Product.new('G01', 'Green Widget', 24.95),
  BasketSystem::Product.new('B01', 'Blue Widget', 7.95)
]

product_catalog = BasketSystem::ProductCatalog.new(products)
delivery_charge_rule = BasketSystem::DeliveryChargeRule.new
offer = BasketSystem::Offer.new

puts "=== Test Case: R01, R01 ==="
basket = BasketSystem::Basket.new(product_catalog, delivery_charge_rule, offer)
basket.add('R01').add('R01')

total_price = basket.instance_variable_get(:@products).sum(&:price)
puts "Total price before discount: $#{total_price}"

discount = offer.apply(basket.instance_variable_get(:@products))
puts "Discount: $#{discount}"

subtotal = total_price - discount
puts "Subtotal after discount: $#{subtotal}"

delivery = delivery_charge_rule.calculate(subtotal)
puts "Delivery charge: $#{delivery}"

final_total = subtotal + delivery
puts "Final total: $#{final_total}"
puts "Expected: $54.37"
puts "Actual formatted: #{basket.total_formatted}"
puts

puts "=== Manual calculation ==="
puts "2 red widgets: $32.95 each"
puts "Total: $65.90"
puts "Discount (1 pair, half price on second): $16.475"
puts "Subtotal: $65.90 - $16.475 = $49.425"
puts "Delivery (under $50): $4.95"
puts "Final: $49.425 + $4.95 = $54.375"
puts "Should round to: $54.38 (standard rounding) or $54.37 (banker's rounding)"
