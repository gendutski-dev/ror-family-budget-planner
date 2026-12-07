class Transaction < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :loan, optional: true
  has_many :transaction_details, dependent: :restrict_with_error

  # “Child” side — points to another transaction (e.g. refund, reversal, correction)
  belongs_to :related_transaction,
    class_name: "Transaction",
    optional:   true
  # The “parent” side — other transactions that point to this transaction
  has_many :related_transactions,
    class_name:  "Transaction",
    foreign_key: :related_transaction_id,
    inverse_of:  :related_transaction,
    dependent:   :nullify

  enum :input_type, {
    manual: 1,
    scan:   2
  }

  enum :transaction_type, {
    unknown:                0,
    income:                 1,
    expense:                2,
    saving_contribution:    3,
    saving_withdrawal:      4,
    saving_opening_balance: 5,
    loan_disbursement:      6,
    loan_principal_payment: 7
  }

  validates :total_amount, numericality: { greater_than: 0 }
  validates :transaction_dt, presence: true
  validates :input_type, presence: true
end
