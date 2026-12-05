class CreateCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :categories do |t|
      t.references :parent, null: true, foreign_key: { to_table: :categories }
      t.string :name, limit: 100, null: false
      t.integer :category_type, null: false, limit: 1
      t.decimal :initial_budget, null: false, default: 0

      t.timestamps
    end
    add_index :categories, [ :category_type, :name ], unique: true
  end
end
