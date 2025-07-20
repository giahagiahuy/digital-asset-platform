class Asset < ApplicationRecord
  belongs_to :user
  has_many :purchase_items, dependent: :destroy
  has_many :purchases, through: :purchase_items

  validates :title, presence: true, length: { maximum: 100 }
  validates :description, presence: true
  validates :file_url, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
