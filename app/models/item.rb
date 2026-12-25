class Item < ApplicationRecord
  has_one_attached :image
  has_many :order_items, dependent: :restrict_with_error

  validates :item, presence: true
  validates :explain, presence: true
  validates :price, presence: true
  validates :image, presence: true
end