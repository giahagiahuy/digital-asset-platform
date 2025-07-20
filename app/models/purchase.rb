class Purchase < ApplicationRecord
  belongs_to :user
  has_many :purchase_items
  has_many :assets, through: :purchase_items

  validates :user_id, presence: true
end
