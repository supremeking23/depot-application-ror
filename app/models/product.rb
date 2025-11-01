class Product < ApplicationRecord
  has_one_attached :image

  # Broadcast updates to products list
  # uses Hotwire Turbo Streams to update all connected clients
  after_commit-> { broadcast_refresh_later_to "products" }
end
