class AddingUnexpectedBudgetToTransactions < ActiveRecord::Migration[8.0]
  def change
    change_column_null :transactions, :category_id, true
    add_reference :transactions, :loan, null: true, foreign_key: true
    add_reference :transactions, :related_transaction, null: true, foreign_key: { to_table: :transactions }
    add_column :transactions, :transaction_type, :integer, null: false, default: 0
  end
end
