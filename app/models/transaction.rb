class Transaction < ApplicationRecord
  belongs_to :category
  has_many :transaction_details, dependent: :restrict_with_error

  enum :input_type, {
    manual: 1,
    scan:   2
  }

  validates :total_amount, numericality: { greater_than: 0 }
  validates :transaction_dt, presence: true
  validates :input_type, presence: true
end
