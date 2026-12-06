require "test_helper"

class TransactionDetailTest < ActiveSupport::TestCase
  test "should save pending transaction detail with valid attributes" do
    trx = transactions(:income)

    detail = trx.transaction_details.new(
      amount:       1_000_000,
      quantity:     1,
      total_amount: 1_000_000,
      name:         "Bonus",
      status:       :pending
    )

    assert detail.save
  end

  test "should save non pending transaction detail with valid attributes" do
    trx  = transactions(:expense)
    item = items(:two)

    detail = trx.transaction_details.new(
      item_id:      item.id,
      name:         "1kg Cooking Oil",
      amount:       40_000,
      quantity:     2,
      total_amount: 80_000,
      status:       :saved
    )

    assert detail.save
  end

  test "must not be able to save of a non-pending transaction detail without an existing item." do
    trx = transactions(:expense)

    detail = trx.transaction_details.new(
      amount: 1000000,
      name:   "Bonus",
      status: :saved
    )

    assert_not detail.valid?
  end
end
