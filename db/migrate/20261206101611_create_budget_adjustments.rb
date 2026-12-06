class CreateBudgetAdjustments < ActiveRecord::Migration[8.0]
  def change
    create_table :budget_adjustments do |t|
      t.references :source_budget, null: false, foreign_key: { to_table: :budgets }
      t.references :destination_budget, null: false, foreign_key: { to_table: :budgets }

      t.decimal :amount, null: false, precision: 10, scale: 2
      t.string :reason, null: false
      t.text :note
      t.datetime :adjusted_at, null: false

      t.timestamps
    end
  end
end
