require "test_helper"

class ItemTest < ActiveSupport::TestCase
  test "should save item with valid attributes" do
    item = Item.create(name: "2kg Cooking Oil")
    assert item.save
  end

  test "should not duplicate item name" do
    existing_item = items(:one)

    duplicate_item = Item.new(name: existing_item.name)

    assert_not duplicate_item.valid?
    assert_includes duplicate_item.errors[:name], "has already been taken"
  end
end
