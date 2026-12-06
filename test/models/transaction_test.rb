require "test_helper"

class TransactionTest < ActiveSupport::TestCase
  test "should save transaction with valid attributes" do
    category = categories(:salary)

    trx = category.transactions.new(
      total_amount:   20_000_000,
      transaction_dt: "2026-10-31",
      is_draft:       false,
      input_type:     :manual
    )

    assert trx.save
  end

  test "should only save transaction with total_amount greater than zero" do
   category = categories(:groceries)

   trx = category.transactions.new(
     total_amount:   0,
     transaction_dt: "2026-10-31",
     input_type:     :manual
   )

   assert_not trx.valid?
 end
end
