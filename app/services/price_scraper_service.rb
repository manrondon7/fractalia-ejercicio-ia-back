# frozen_string_literal: true

# Service Object that simulates price updates for WoW Auction House items.
# In a real scenario, this would scrape data from the Blizzard API or
# third-party AH tracking services.
class PriceScraperService
  # Rarity affects price volatility
  VOLATILITY = {
    "common"    => 0.05,
    "uncommon"  => 0.10,
    "rare"      => 0.15,
    "epic"      => 0.20,
    "legendary" => 0.25
  }.freeze

  def initialize(item = nil)
    @item = item
    @items = item ? [item] : Item.all
  end

  # Update prices for one or all items
  # Returns a summary of updates
  def call
    results = @items.map do |item|
      old_price = item.current_price
      new_price = generate_new_price(item)
      item.update_price(new_price)

      {
        id: item.id,
        name: item.name,
        old_price: old_price.round(2),
        new_price: new_price.round(2),
        change_percentage: calculate_change(old_price, new_price)
      }
    end

    {
      updated_at: Time.now.iso8601,
      items_updated: results.size,
      updates: results
    }
  end

  private

  # Generate a random price fluctuation based on item rarity
  def generate_new_price(item)
    volatility = VOLATILITY.fetch(item.rarity, 0.10)
    change_factor = rand(-volatility..volatility)
    new_price = item.current_price * (1 + change_factor)

    # Ensure price never goes below 1
    [new_price.round(2), 1.0].max
  end

  def calculate_change(old_price, new_price)
    return 0.0 if old_price.zero?

    ((new_price - old_price) / old_price * 100).round(2)
  end
end
