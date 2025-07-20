class User < ApplicationRecord
  has_many :assets
  has_many :purchases

  enum role: { customer: 0, creator: 1, admin: 2 }

  validates :email, presence: true, uniqueness: true
  validates :role, presence: true
end
