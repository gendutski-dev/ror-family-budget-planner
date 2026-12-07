require "test_helper"

class LoanTest < ActiveSupport::TestCase
  test "should save loan with due date" do
    loan = Loan.create(
      lender_name:      "Mr. X",
      loan_type:        :personal,
      principal_amount: 1_000_000,
      borrowed_at:      Date.current,
      due_date:         1.month.from_now,
      status:           :active
    )
    assert loan.save
  end

  test "should save loan without due date" do
    loan = Loan.create(
      lender_name:      "Mr. X",
      loan_type:        :personal,
      principal_amount: 1_000_000,
      borrowed_at:      Date.current,
      status:           :active
    )
    assert loan.save
  end

  test "should only save loan with amount greater than zero" do
    zero_loan = Loan.new(
      lender_name:      "Mr. X",
      loan_type:        :personal,
      principal_amount: 0,
      borrowed_at:      Date.current,
      due_date:         1.month.from_now,
      status:           :active
    )

    negative_loan = Loan.new(
      lender_name:      "Mr. X",
      loan_type:        :personal,
      principal_amount: -1_000_000,
      borrowed_at:      Date.current,
      due_date:         1.month.from_now,
      status:           :active
    )

    assert_not zero_loan.valid?
    assert_not negative_loan.valid?
  end
end
