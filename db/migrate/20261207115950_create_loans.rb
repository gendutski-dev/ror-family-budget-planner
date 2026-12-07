class CreateLoans < ActiveRecord::Migration[8.0]
  def change
    create_table :loans do |t|
      t.string :lender_name, limit: 150, null: false
      t.integer :loan_type, limit: 1, null: false
      t.decimal :principal_amount, precision: 10, scale: 2, null: false
      t.date :borrowed_at, null: false
      t.date :due_date
      t.integer :status, limit: 1, null: false
      t.text :note

      t.timestamps
    end
    add_index :loans, [ :loan_type, :status, :borrowed_at, :due_date ]
  end
end
