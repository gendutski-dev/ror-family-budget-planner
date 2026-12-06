class Item < ApplicationRecord
  has_many :transaction_details, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true, length: { maximum: 100 }
end
