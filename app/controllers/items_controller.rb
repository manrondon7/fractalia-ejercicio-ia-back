# frozen_string_literal: true

# Thin controller following Rails conventions.
# Business logic is delegated to Service Objects.
class ItemsController < ApplicationController
  before_action :seed_items, only: [:index, :show, :history, :alerts]

  # GET /items
  # Lists all items with their current prices
  def index
    items = Item.all
    render json: { items: items.map(&:as_json) }
  end

  # GET /items/:id
  # Show a single item
  def show
    item = Item.find(params[:id])
    if item
      render json: { item: item.as_json }
    else
      render json: { error: "Item not found" }, status: :not_found
    end
  end

  # GET /items/:id/history
  # Returns price history formatted for charts (JSON simple)
  def history
    item = Item.find(params[:id])
    if item.nil?
      return render json: { error: "Item not found" }, status: :not_found
    end

    history = item.price_history
    render json: {
      item_id: item.id,
      item_name: item.name,
      rarity: item.rarity,
      current_price: item.current_price,
      average_price: item.average_price.round(2),
      data_points: history.size,
      labels: history.map { |h| h[:timestamp] },
      prices: history.map { |h| h[:price] }
    }
  end

  # POST /items/scrape
  # Triggers price update simulation for all items
  def scrape
    result = PriceScraperService.new.call
    render json: result
  end

  # POST /items/:id/scrape
  # Triggers price update simulation for a single item
  def scrape_single
    item = Item.find(params[:id])
    if item.nil?
      return render json: { error: "Item not found" }, status: :not_found
    end

    result = PriceScraperService.new(item).call
    render json: result
  end

  # GET /alerts
  # Returns items with price drops > 20% from their historical average
  def alerts
    items = Item.all
    alerts = items.select { |item| item.price_drop_percentage > 20 }

    render json: {
      alert_count: alerts.size,
      threshold: "20%",
      generated_at: Time.now.iso8601,
      alerts: alerts.map do |item|
        {
          id: item.id,
          name: item.name,
          rarity: item.rarity,
          current_price: item.current_price,
          average_price: item.average_price.round(2),
          drop_percentage: item.price_drop_percentage
        }
      end
    }
  end

  private

  # Automatically seed default items if none exist
  def seed_items
    Item.seed_defaults! if Item.count == 0
  end
end
