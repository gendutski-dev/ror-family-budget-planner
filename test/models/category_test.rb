require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "should save category with valid attributes" do
    category = Category.new(
      name:          "Monthly Salary",
      category_type: :income,
    )

    assert category.save
  end

  test "should reject invalid category" do
    category = Category.new(
      name:          "Monthly Salary",
      category_type: :liability,
    )

    assert_not category.valid?
    assert_includes category.errors[:category_type], "is not included in the list"
  end

  test "should not duplicate category names with same category_type" do
    category = Category.new(
      name:          "Payment Salary",
      category_type: :income,
    )

    assert category.save

    duplicate = Category.new(
      name:          "Payment Salary",
      category_type: :income,
    )

    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], "has already been taken"
  end
end
