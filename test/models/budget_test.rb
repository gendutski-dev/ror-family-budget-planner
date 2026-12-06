require "test_helper"

class BudgetTest < ActiveSupport::TestCase
  test "should save budget with valid attributes" do
    category = categories(:groceries)

    budget = category.budgets.new(
      amount: 1000000,
      month:  Date.current.month,
      year:   Date.current.year
    )

    assert budget.save
  end

  test "should not save budget with same category, month, and year" do
    target_budget = budgets(:next_month_groceries_budget)

    budget = Budget.new(
      category: target_budget.category,
      amount:   1400000,
      month:    target_budget.month,
      year:     target_budget.year
    )
    assert_not budget.valid?

    assert_includes budget.errors[:category_id], "has already been taken"
  end

  test "should only save budget with amount greater than or equal zero" do
    category = categories(:entertainment)

    budget = category.budgets.new(
      amount: -10,
      month:  Date.current.month,
      year:   Date.current.year
    )

    assert_not budget.valid?
  end

  test "should only save budget within valid period" do
    category = categories(:entertainment)

    budget = category.budgets.new(
      amount: 0,
      month:  :december,
      year:   Date.current.year - 2
    )

    assert_not budget.valid?
  end
end
