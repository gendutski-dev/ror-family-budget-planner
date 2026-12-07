class AddInitialBalanceToCategories < ActiveRecord::Migration[8.0]
  def change
    add_column :categories, :initial_balance, :decimal,
      precision: 10, scale: 2, default: 0, null: false,
      comment: "Initial balance is only relevant for savings type categories."
  end
end
