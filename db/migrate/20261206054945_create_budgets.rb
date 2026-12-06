class CreateBudgets < ActiveRecord::Migration[8.0]
  def change
    create_table :budgets do |t|
      t.references :category, null: false, foreign_key: { to_table: :categories }
      t.decimal :amount, null: false, precision: 10, scale: 2
      t.integer :month, limit: 1, null: false
      t.integer :year, limit: 2, null: false

      t.timestamps
    end
    add_index :budgets, [ :category_id, :month, :year ], unique: true
  end
end
