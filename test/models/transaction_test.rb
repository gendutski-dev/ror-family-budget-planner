require "test_helper"

class TransactionTest < ActiveSupport::TestCase
  test "should save transaction with valid category" do
    category = categories(:salary)

    trx = category.transactions.new(
      total_amount:     20_000_000,
      transaction_dt:   "2026-10-31",
      is_draft:         false,
      input_type:       :manual,
      transaction_type: :income
    )

    assert trx.save
  end

  test "should save transaction with valid loan" do
    loan = loans(:one)
    trx  = loan.transactions.new(
      total_amount:     1_000_000,
      transaction_dt:   Date.current,
      is_draft:         false,
      input_type:       :manual,
      transaction_type: :loan_disbursement
    )

    assert trx.save
  end

  test "should save transaction with valid related transaction" do
    source_trx = transactions(:loan)
    trx        = source_trx.related_transactions.new(
      total_amount:     500_000,
      transaction_dt:   1.days.from_now,
      is_draft:         false,
      input_type:       :manual,
      transaction_type: :loan_disbursement
    )

    assert trx.save
  end

  test "should only save transaction with total_amount greater than zero" do
   category = categories(:groceries)

   trx = category.transactions.new(
     total_amount:     0,
     transaction_dt:   "2026-10-31",
     input_type:       :manual,
     transaction_type: :expense
   )

   assert_not trx.valid?
 end
end
