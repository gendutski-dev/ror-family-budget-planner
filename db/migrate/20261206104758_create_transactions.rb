class CreateTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :transactions do |t|
      t.references :category, null: false, foreign_key: true
      t.decimal :total_amount, null: false, precision: 10, scale: 2
      t.date :transaction_dt, null: false
      t.boolean :is_draft, null: false, default: true
      t.integer :input_type, limit: 1

      t.timestamps
    end
  end
end
