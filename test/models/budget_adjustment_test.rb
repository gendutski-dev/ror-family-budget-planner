require "test_helper"

class BudgetAdjustmentTest < ActiveSupport::TestCase
  test "should able to move budget with same year and month" do
    adjustment = BudgetAdjustment.new(
      source_budget:      budgets(:next_month_entertainment_budget),
      destination_budget: budgets(:next_month_groceries_budget),
      amount:             400000.00,
      reason:             "Essential spending increase",
      note:               "Increased daily grocery expenses",
      adjusted_at:        Time.now,
    )

    assert adjustment.save
  end

  test "shouldn't able to move budget without same year and month" do
    adjustment = BudgetAdjustment.new(
      source_budget:      budgets(:last_month),
      destination_budget: budgets(:next_month_groceries_budget),
      amount:             400000.00,
      reason:             "Essential spending increase",
      note:               "Increased daily grocery expenses",
      adjusted_at:        Time.now,
    )

    assert_not adjustment.valid?
  end

  test "shouldn't able to save same budget" do
    adjustment = BudgetAdjustment.new(
      source_budget:      budgets(:next_month_entertainment_budget),
      destination_budget: budgets(:next_month_entertainment_budget),
      amount:             400000.00,
      reason:             "Essential spending increase",
      note:               "Increased daily entertainment expenses",
      adjusted_at:        Time.now,
    )

    assert_not adjustment.valid?
  end

  test "should only save budget adjusment with amount greater than zero" do
    adjustment = BudgetAdjustment.new(
      source_budget:      budgets(:next_month_entertainment_budget),
      destination_budget: budgets(:next_month_groceries_budget),
      amount:             0,
      reason:             "Essential spending increase",
      note:               "Increased daily grocery expenses",
      adjusted_at:        Time.now,
    )

    assert_not adjustment.valid?
  end
end
