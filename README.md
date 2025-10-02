# Basket System

Shopping basket implementation with promotional offers and tiered delivery pricing.

## Implementation

Clean object-oriented design using dependency injection and strategy pattern:

```ruby
basket = Basket.new(catalog, delivery_rule, offer)
basket.add('R01').add('G01').total_formatted  # => "$60.85"
```

**Core classes:**
- `Product` - immutable value object with price/code
- `ProductCatalog` - product lookup service
- `DeliveryChargeRule` - tiered delivery pricing (< $50: $4.95, < $90: $2.95, $90+: free)  
- `Offer` - promotional discount strategy (BOGO 50% off red widgets)
- `Basket` - pricing orchestration with cent-based money handling

## Usage

```bash
bundle install && rspec    # 56 tests across 5 spec files
ruby demo.rb               # interactive demo
```

## Test Coverage

Comprehensive unit tests for all classes including edge cases, boundary conditions, and error handling. Strategy pattern allows easy extension of offers and delivery rules without modifying core logic.
