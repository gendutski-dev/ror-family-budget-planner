class Loan < ApplicationRecord
  has_many :transactions, dependent: :nullify

  enum :loan_type, {
    personal: 0,
    bank:     1,
    other:    2
  }, validate: true

  enum :status, {
    active:    0,
    paid:      1,
    cancelled: 2
  }, validate: true

  validates :lender_name, presence: true
  validates :principal_amount, numericality: { greater_than: 0 }
  validates :borrowed_at, presence: true
end
