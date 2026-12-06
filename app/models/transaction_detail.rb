class TransactionDetail < ApplicationRecord
  belongs_to :transaction_record, class_name: "Transaction", foreign_key: :transaction_id
  belongs_to :item, optional: true

  enum :status, {
    pending: 0,
    saved:   1
  }, validate: true

  validates :item, presence: true, if: :saved?
  validates :name, presence: true
  validates :amount, numericality: { greater_than: 0 }
end
