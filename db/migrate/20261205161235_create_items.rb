class CreateItems < ActiveRecord::Migration[8.0]
  def change
    create_table :items do |t|
      t.string :name, limit: 100, null: false
      t.integer :num_of_transaction, null: false, default: 0
      t.integer :total_quantity, null: false, default: 0
      t.decimal :min_price, precision: 10, scale: 2
      t.decimal :max_price, precision: 10, scale: 2

      t.timestamps
    end
    add_index :items, :name, unique: true
  end
end
