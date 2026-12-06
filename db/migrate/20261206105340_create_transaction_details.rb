class CreateTransactionDetails < ActiveRecord::Migration[8.0]
  def change
    create_table :transaction_details do |t|
      t.references :transaction, null: false, foreign_key: { to_table: :transactions }
      t.references :item, null: true, foreign_key: { to_table: :items }
      t.string :name, limit: 100, null: false
      t.integer :quantity, null: false, default: 0
      t.decimal :amount, null: false, precision: 10, scale: 2
      t.decimal :total_amount, null: false, precision: 10, scale: 2
      t.integer :status, null: false, limit: 1, default: 1

      t.timestamps
    end
  end
end
