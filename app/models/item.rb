# frozen_string_literal: true

# Item model backed by Redis instead of ActiveRecord.
# Stores item metadata and price data entirely in Redis.
class Item
  ITEMS_KEY = "items"
  ITEM_KEY_PREFIX = "item"

  attr_accessor :id, :name, :rarity, :current_price

  def initialize(attributes = {})
    @id = attributes[:id] || attributes["id"]
    @name = attributes[:name] || attributes["name"]
    @rarity = attributes[:rarity] || attributes["rarity"]
    @current_price = (attributes[:current_price] || attributes["current_price"]).to_f
  end

  # Persist the item to Redis
  def save
    @id ||= SecureRandom.uuid
    REDIS.hset(item_key, {
      id: @id,
      name: @name,
      rarity: @rarity,
      current_price: @current_price
    })
    REDIS.sadd(ITEMS_KEY, @id)
    self
  end

  # Update the current price and record it in history
  def update_price(new_price)
    @current_price = new_price.to_f
    REDIS.hset(item_key, "current_price", @current_price)
    record_price_history(@current_price)
  end

  # Get full price history as array of { timestamp:, price: }
  def price_history
    raw = REDIS.lrange(history_key, 0, -1)
    raw.map do |entry|
      parsed = JSON.parse(entry)
      { timestamp: parsed["timestamp"], price: parsed["price"].to_f }
    end
  end

  # Average of all historical prices
  def average_price
    history = price_history
    return 0.0 if history.empty?

    history.sum { |h| h[:price] } / history.size
  end

  # Percentage drop from average (positive = drop)
  def price_drop_percentage
    avg = average_price
    return 0.0 if avg.zero?

    ((avg - @current_price) / avg * 100).round(2)
  end

  # --- Class methods ---

  def self.all
    ids = REDIS.smembers(ITEMS_KEY)
    ids.map { |id| find(id) }.compact
  end

  def self.find(id)
    data = REDIS.hgetall("#{ITEM_KEY_PREFIX}:#{id}")
    return nil if data.empty?

    new(data)
  end

  def self.count
    REDIS.scard(ITEMS_KEY)
  end

  # Seed some default WoW items if none exist
  def self.seed_defaults!
    return if count > 0

    default_items = [
      { name: "Thunderfury, Blessed Blade of the Windseeker", rarity: "legendary", current_price: 250_000 },
      { name: "Sulfuras, Hand of Ragnaros", rarity: "legendary", current_price: 180_000 },
      { name: "Warglaive of Azzinoth", rarity: "legendary", current_price: 320_000 },
      { name: "Shadowmourne", rarity: "legendary", current_price: 200_000 },
      { name: "Ashes of Al'ar", rarity: "epic", current_price: 150_000 },
      { name: "Invincible's Reins", rarity: "epic", current_price: 175_000 },
      { name: "Flask of the Titans", rarity: "rare", current_price: 450 },
      { name: "Greater Fire Protection Potion", rarity: "uncommon", current_price: 85 },
      { name: "Arcane Crystal", rarity: "rare", current_price: 1_200 },
      { name: "Black Lotus", rarity: "rare", current_price: 3_500 }
    ]

    default_items.each do |attrs|
      item = new(attrs)
      item.save
      # Seed some initial price history
      5.times do |i|
        variation = attrs[:current_price] * rand(-0.15..0.15)
        historical_price = (attrs[:current_price] + variation).round(2)
        item.send(:record_price_history, historical_price, (Time.now - (5 - i).days).iso8601)
      end
    end
  end

  def as_json(_options = {})
    {
      id: @id,
      name: @name,
      rarity: @rarity,
      current_price: @current_price,
      average_price: average_price.round(2),
      price_drop_percentage: price_drop_percentage
    }
  end

  private

  def item_key
    "#{ITEM_KEY_PREFIX}:#{@id}"
  end

  def history_key
    "#{ITEM_KEY_PREFIX}:#{@id}:history"
  end

  def record_price_history(price, timestamp = nil)
    entry = {
      timestamp: timestamp || Time.now.iso8601,
      price: price
    }.to_json
    REDIS.rpush(history_key, entry)
  end
end
