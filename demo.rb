#!/usr/bin/env ruby
# frozen_string_literal: true

# Demo script showing the Acme Widget Co basket system in action

require_relative 'lib/basket_system/product'
require_relative 'lib/basket_system/catalogue'
require_relative 'lib/basket_system/delivery_rules'
require_relative 'lib/basket_system/offers/buy_one_get_second_half_price'
require_relative 'lib/basket_system/basket'

puts "=== Acme Widget Co Basket System Demo ==="
puts

# Setup product catalog
products = [
  BasketSystem::Product.new('R01', 'Red Widget', 32.95),
  BasketSystem::Product.new('G01', 'Green Widget', 24.95),
  BasketSystem::Product.new('B01', 'Blue Widget', 7.95)
]

product_catalog = BasketSystem::ProductCatalog.new(products)
delivery_charge_rule = BasketSystem::DeliveryChargeRule.new
offer = BasketSystem::Offer.new

puts "Products available:"
products.each do |product|
  puts "  #{product.code}: #{product.name} - $#{'%.2f' % product.price}"
end
puts

puts "Delivery Rules:"
puts "  Under $50.00: $4.95"
puts "  $50.00-$89.99: $2.95" 
puts "  $90.00+: Free"
puts

puts "Special Offer:"
puts "  Buy one Red Widget, get the second half price!"
puts

# Test cases from the requirements
test_cases = [
  { products: ['B01', 'G01'], expected: '$37.85' },
  { products: ['R01', 'R01'], expected: '$54.37' },
  { products: ['R01', 'G01'], expected: '$60.85' },
  { products: ['B01', 'B01', 'R01', 'R01', 'R01'], expected: '$98.27' }
]

puts "=== Test Cases ==="
test_cases.each do |test_case|
  basket = BasketSystem::Basket.new(product_catalog, delivery_charge_rule, offer)
  
  test_case[:products].each { |code| basket.add(code) }
  
  puts "#{test_case[:products].join(', ')} => #{basket.total_formatted} (expected #{test_case[:expected]})"
end

puts
puts "=== Interactive Demo ==="
puts "Create your own basket!"

basket = BasketSystem::Basket.new(product_catalog, delivery_charge_rule, offer)

puts "Available commands:"
puts "  add <code> - Add product to basket (R01, G01, B01)"
puts "  total - Show current total"
puts "  exit - Exit demo"
puts

loop do
  print "> "
  input = gets.chomp.split

  case input[0]&.downcase
  when 'add'
    if input[1] && ['R01', 'G01', 'B01'].include?(input[1].upcase)
      code = input[1].upcase
      product = product_catalog.find_by_code(code)
      basket.add(code)
      puts "Added #{product.name} ($#{'%.2f' % product.price})"
    else
      puts "Please specify a valid product code: R01, G01, or B01"
    end
  when 'total'
    puts "Current total: #{basket.total_formatted}"
  when 'exit'
    puts "Thanks for using the Acme Widget Co basket system!"
    break
  else
    puts "Unknown command. Try 'add <code>', 'total', or 'exit'"
  end
end
